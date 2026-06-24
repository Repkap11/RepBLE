# Local path and container path names match
# so VS Code ctrl-click on paths opens files
# This works since VS Code sort of treats the project root as "/".

PROJECT_NAME=rep_ble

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
shell: SCRIPT=shell.sh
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


docker_run:
	mkdir -p zephyrproject/west-manifest

	cat west.yml > zephyrproject/west-manifest/west.yml

	docker run --name ${PROJECT_NAME} -it --rm \
		--network="host" \
	    --privileged \
        -v /dev/bus/usb:/dev/bus/usb \
		-v ${PWD}/workdir:/workdir \
		-v ${PWD}/zephyrproject:/zephyrproject \
		-v /run/media/:/run/media/ \
		--entrypoint "/bin/bash" \
		${PROJECT_NAME}:latest ${SCRIPT} ${PRISTINE}

# 	@echo Rebuilding compile_commands

	@cp workdir/build/compile_commands.json workdir/build/compile_commands_local.json

	@sed -i 's|\"/workdir|\"${PWD}/workdir|g' workdir/build/compile_commands_local.json
	@sed -i 's|-I/workdir|-I${PWD}/workdir|g' workdir/build/compile_commands_local.json
	@sed -i 's|=/workdir|=${PWD}/workdir|g' workdir/build/compile_commands_local.json
	@sed -i 's| /workdir| ${PWD}/workdir|g' workdir/build/compile_commands_local.json

	@sed -i 's|\"/zephyrproject|\"${PWD}/zephyrproject|g' workdir/build/compile_commands_local.json
	@sed -i 's|-I/zephyrproject|-I${PWD}/zephyrproject|g' workdir/build/compile_commands_local.json
	@sed -i 's|=/zephyrproject|=${PWD}/zephyrproject|g' workdir/build/compile_commands_local.json
	@sed -i 's| /zephyrproject| ${PWD}/zephyrproject|g' workdir/build/compile_commands_local.json

	@sed -i 's|-specs=picolibc.specs||g' workdir/build/compile_commands_local.json
	@sed -i 's|\"/opt/toolchains/.*arm-zephyr-eabi-gcc|\"arm-none-eabi-gcc|g' workdir/build/compile_commands_local.json

clean-setup:
	rm -rf zephyrproject

clean:
	rm -rf workdir/build

format-all:
	find workdir/${PROJECT_NAME} \( -iname '*.h' -o -iname '*.c' \)\
	| xargs clang-format -i


.PHONY: default image setup flash build pristine shell run attach clean-setup clean