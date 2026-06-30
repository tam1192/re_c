#include <stdio.h>
#include "myProfile.h"

int main(void)
{
    Profile user = newProfile("test", 23);
    printf("user: %s", user.user_name);

    return 0;
}
