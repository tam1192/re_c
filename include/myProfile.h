#ifndef MYPROFILE
#define MYPROFILE
typedef unsigned int Uint;

typedef struct Profile
{
    char *user_name;
    Uint user_age;

} Profile;

Profile newProfile(char *username, Uint user_age);
#endif // MYPROFILE