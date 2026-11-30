@import libstella;

int main(void) {
    struct retro_system_info info = {0};
    retro_get_system_info(&info);
    return retro_api_version() != RETRO_API_VERSION || info.library_name == 0;
}
