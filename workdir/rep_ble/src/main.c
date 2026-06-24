#include <zephyr/logging/log.h>
#include <zephyr/shell/shell.h>

LOG_MODULE_REGISTER(main, CONFIG_LOG_DEFAULT_LEVEL);

int main(void)
{
    LOG_INF("Calling RepBLE Main");
}

static int cmd_reboot_df2(const struct shell *sh, size_t argc, char **argv)
{
    NRF_POWER->GPREGRET = 0x57;
    NVIC_SystemReset();
    return 0;
}

SHELL_CMD_ARG_REGISTER(reboot_df2, NULL, "Reboots into DF2 Bootloader", cmd_reboot_df2, 0, 0);