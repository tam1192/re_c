#include "myProfile.h"
Profile newProfile(char *username, Uint user_age)
{
    Profile user;
    user.user_name = username;
    user.user_age = user_age;
    return user;
}