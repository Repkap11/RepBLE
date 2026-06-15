# Local path and container path names match
# so VS Code ctrl-click on paths opens files
# This works since VS Code sort of treats the project root as "/".

PROJECT_NAME=rep_zep

SCRIPT=
PRISTINE=

default: build


# Always update workdir/${PROJECT_NAME}/VERSION if needed
$(shell bash update_six15_git_version_if_needed.sh > /dev/null)

image:
	docker build -t ${PROJECT_NAME} .

setup: SCRIPT=setup.sh
flash: SCRIPT=flash.sh
build pristine: SCRIPT=build.sh
shell: SCRIPT=
run: SCRIPT=run.sh
attach: SCRIPT=attach.sh

pristine: PRISTINE=--pristine

setup: docker_run
flash: docker_run
build: docker_run
pristine: docker_run
shell: docker_run
run: docker_run
attach: docker_run

GITLAB_USER_NAME=gitlab-ci-token
# CI_JOB_TOKEN set from gitlab-ci build env

ifndef CI_JOB_TOKEN
  GITLAB_USER_NAME=prepka
  CI_JOB_TOKEN=$(shell cat /home/prepka/prepka-gitlab-token.txt)
endif

# ST-LINK_gdbserver seems to bind to localhost, so network=host is easier.
docker_run:
	mkdir -p zephyrproject/west-manifest

	cat west.yml | \
	 sed 's#$$$\{GITLAB_USER_NAME\}#${GITLAB_USER_NAME}#' | \
	 sed 's#$$$\{CI_JOB_TOKEN\}#${CI_JOB_TOKEN}#' \
	> zephyrproject/west-manifest/west.yml

	docker run --name ${PROJECT_NAME} -it --rm \
		--network="host" \
		-v ${PWD}/workdir:/workdir \
		-v ${PWD}/zephyrproject:/zephyrproject \
		--entrypoint "/bin/bash" \
		${PROJECT_NAME}:latest ${SCRIPT} ${PRISTINE}

# 	@echo Rebuilding compile_commands

	@cp workdir/build/${PROJECT_NAME}/compile_commands.json workdir/build/${PROJECT_NAME}/compile_commands_local.json

	@sed -i 's|\"/workdir|\"${PWD}/workdir|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json
	@sed -i 's|-I/workdir|-I${PWD}/workdir|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json
	@sed -i 's|=/workdir|=${PWD}/workdir|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json
	@sed -i 's| /workdir| ${PWD}/workdir|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json

	@sed -i 's|\"/zephyrproject|\"${PWD}/zephyrproject|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json
	@sed -i 's|-I/zephyrproject|-I${PWD}/zephyrproject|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json
	@sed -i 's|=/zephyrproject|=${PWD}/zephyrproject|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json
	@sed -i 's| /zephyrproject| ${PWD}/zephyrproject|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json

	@sed -i 's|-specs=picolibc.specs||g' workdir/build/${PROJECT_NAME}/compile_commands_local.json
	@sed -i 's|\"/opt/toolchains/.*arm-zephyr-eabi-gcc|\"arm-none-eabi-gcc|g' workdir/build/${PROJECT_NAME}/compile_commands_local.json

clean-setup:
	rm -rf zephyrproject

clean:
	rm -rf workdir/build

.PHONY: default image setup flash build pristine shell run attach clean-setup clean