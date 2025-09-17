#[test_only]
module automatic_bike::bike_tests {
    use std::unit_test::assert_eq;
    use automatic_bike::bike;


    #[test]
    fun test_that_bike_can_turn_on() {
        let mut my_bike = bike::new(false);

        assert_eq!(bike::turn_on_bike(&mut my_bike), true);
        assert_eq!(bike::is_on(&my_bike), true);   
    }

    #[test]
    fun test_that_bike_can_turn_off() {
        let mut my_bike = bike::new(true);

        assert_eq!(bike::turn_off_bike(&mut my_bike), false);
        assert_eq!(bike::is_on(&my_bike), false);
    }

    #[test]
    fun test_that_bike_can_change_gear() {
        let mut my_bike = bike::new(true);

        bike::change_gear(2, &mut my_bike);
        assert_eq!(bike::get_current_gear(&my_bike), 2);

        bike::change_gear(4, &mut my_bike);
        assert_eq!(bike::get_current_gear(&my_bike), 4);
    }

    #[test]
    #[expected_failure]
    fun test_that_bike_aborts_on_invalid_gear() {
        let mut my_bike = bike::new(true);
            bike::change_gear(5, &mut my_bike);
    }

    #[test]
    #[expected_failure]
    fun test_that_bike_aborts_on_zero_gear() {
        let mut my_bike = bike::new(true);
            bike::change_gear(0, &mut my_bike);
    }

    #[test]
    fun test_that_bike_can_accelerate_on_gear_one() {
        let mut my_bike = bike::new(true);

        bike::change_gear(1, &mut my_bike);
        bike::accelerate(&mut my_bike);
        bike::accelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 2);
    }

    #[test]
    fun test_that_bike_can_accelerate_on_gear_two() {
        let mut my_bike = bike::new(true);
        let mut speed = 20;

        bike::change_gear(1, &mut my_bike);

        loop {
            if (speed == 0) {
                break;
            };
            bike::accelerate(&mut my_bike);
            speed = speed - 1;
        };

        bike::change_gear(2, &mut my_bike);
        bike::accelerate(&mut my_bike);
        bike::accelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 24);
    }

    #[test]
    fun test_that_bike_can_accelerate_on_gear_three() {
        let mut my_bike = bike::new(true);
        let mut speed_one = 20;
        let mut speed_two = 5;

        bike::change_gear(1, &mut my_bike);

        loop {
            if (speed_one == 0) {
                break;
            };
            bike::accelerate(&mut my_bike);
            speed_one = speed_one - 1;
        };

        bike::change_gear(2, &mut my_bike);
        loop {
            if (speed_two == 0) {
                break;
            };
            bike::accelerate(&mut my_bike);
            speed_two = speed_two - 1;
        };

        bike::change_gear(3, &mut my_bike);
        bike::accelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 33);
    }

    #[test]
    fun test_that_bike_can_accelerate_on_gear_four() {
        let mut my_bike = bike::new(true);
        let mut speed = 30;

        bike::change_gear(3, &mut my_bike);

        loop {
            if (speed == 0) {
                break;
            };
            bike::accelerate(&mut my_bike);
            speed = speed - 1;
        };

        bike::change_gear(4, &mut my_bike);
        bike::accelerate(&mut my_bike);

        assert_eq!(bike::get_current_speed(&my_bike), 55);
    }

    #[test]
    fun test_that_bike_does_not_accelerate_when_turned_off() {
        let mut my_bike = bike::new(false);
        bike::change_gear(1, &mut my_bike);
        bike::accelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 0);
    }

    #[test]
    fun test_that_bike_decelerate_on_gear_one() {
        let mut my_bike = bike::new(true);
        
        bike::change_gear(1, &mut my_bike);
        bike::accelerate(&mut my_bike);
        bike::accelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 2);

        bike::decelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 1);
    }

    #[test]
    fun test_that_bike_can_decelerate_on_gear_two() {
        let mut my_bike = bike::new(true);
        let mut speed = 20;

        bike::change_gear(1, &mut my_bike);

        loop {
            if(speed == 0){
                break;
            };
            bike::accelerate(&mut my_bike);
            speed = speed - 1;
        };

        bike::change_gear(2, &mut my_bike);
        bike::accelerate(&mut my_bike);
        bike::accelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 24);

        bike::decelerate(&mut my_bike);
        bike::decelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 20);

        bike::decelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 19);
    }

    #[test]
    fun test_that_bike_does_not_decelerate_below_zero() {
        let mut my_bike = bike::new(true);
        bike::change_gear(1, &mut my_bike);
        bike::decelerate(&mut my_bike);
        assert_eq!(bike::get_current_speed(&my_bike), 0);
    }
}
