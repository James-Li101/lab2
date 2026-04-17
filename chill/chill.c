#include <stdio.h>
#include <stdlib.h>
#include <math.h>

double wind_chill(double T, double V) {
    return 35.74 + 0.6215*T - 35.75*pow(V, 0.16) + 0.4275*T*pow(V, 0.16);
}

void print_header() {
    printf("  Temp   Wind  Chill\n");
    printf(" -----  -----  -----\n");
}

void print_row(double T, double V) {
    printf(" %5.1f  %5.1f  %5.1f\n", T, V, wind_chill(T, V));
}

int main(int argc, char *argv[]) {
    if (argc > 3) {
        fprintf(stderr, "Usage: %s [temperature] [wind_speed]\n", argv[0]);
        return 1;
    }

    if (argc == 1) {
        print_header();
        for (double T = -10.0; T <= 40.0; T += 10.0) {
            printf("\n");
            for (double V = 5.0; V <= 15.0; V += 5.0) {
                print_row(T, V);
            }
        }
    }

    else if (argc == 2) {
        double T = atof(argv[1]);
        if (T >= 50.0 || T <= -99.0) {
            fprintf(stderr, "%s: Temperature must be less than or equal to 50.0 degrees Fahrenheit\n", argv[0]);
            return 1;
        }
        print_header();
        for (double V = 5.0; V <= 15.0; V += 5.0) {
            print_row(T, V);
        }
    }

    else if (argc == 3) {
        double T = atof(argv[1]);
        double V = atof(argv[2]);
        if (T >= 50.0 || T <= -99.0) {
            fprintf(stderr, "%s: Temperature must be less than or equal to 50.0 degrees Fahrenheit\n", argv[0]);
            return 1;
        }
        if (V < 0.5) {
            fprintf(stderr, "%s: Wind velocity must be greater than or equal to 0.5 MPH\n", argv[0]);
            return 1;
        }
        print_header();
        print_row(T, V);
    }

    return 0;
}
