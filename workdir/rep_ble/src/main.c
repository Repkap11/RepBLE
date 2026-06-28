#include <zephyr/logging/log.h>
#include <zephyr/shell/shell.h>

#include <zephyr/app_version.h>
#include <zephyr/version.h>

#include "version.h"

LOG_MODULE_REGISTER(main, CONFIG_LOG_DEFAULT_LEVEL);

int main(void) {
    LOG_INF("Hello RepBLE!!");
}

static int cmd_version(const struct shell *shell, size_t argc, char **argv) {
    char six15_version[256];
    zephyr_version_to_version(APP_VERSION_EXTENDED_STRING, six15_version, sizeof(six15_version));
    shell_print(shell, "Version: %s", six15_version);
    return 0;
}

static int cmd_df2(const struct shell *sh, size_t argc, char **argv) {
    NRF_POWER->GPREGRET = 0x57;
    NVIC_SystemReset();
    return 0;
}

static int cmd_reboot(const struct shell *sh, size_t argc, char **argv) {
    NVIC_SystemReset();
    return 0;
}

SHELL_CMD_ARG_REGISTER(df2, NULL, "Reboots into DF2 Bootloader", cmd_df2, 0, 0);
SHELL_CMD_ARG_REGISTER(reboot, NULL, "Reboots", cmd_reboot, 0, 0);
SHELL_CMD_ARG_REGISTER(version, NULL, "Version", cmd_version, 0, 0);