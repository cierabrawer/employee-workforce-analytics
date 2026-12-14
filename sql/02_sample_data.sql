USE workforce_analytics;


/*employee record data*/
INSERT INTO employees (
    employee_id,
    first_name,
    last_name,
    street,
    city,
    state,
    country
)
VALUES 
    -- SpongeBob SquarePants
    (1, 'SpongeBob', 'SquarePants', NULL, 'Las Vegas', 'Nevada', 'United States'),
    (2, 'Patrick', 'Star', NULL, 'Las Vegas', 'Nevada', 'United States'),
    (3, 'Squidward', 'Tentacles', NULL, 'Chicago', 'Illinois', 'United States'),
    (4, 'Eugene', 'Krabs', NULL, 'Chicago', 'Illinois', 'United States'),
    (5, 'Sandy', 'Cheeks', NULL, 'Dallas', 'Texas', 'United States'),

    -- Adventure Time
    (6, 'Finn', 'Mertens', NULL, 'Seattle', 'Washington', 'United States'),
    (7, 'Jake', 'The Dog', NULL, 'Seattle', 'Washington', 'United States'),
    (8, 'Princess', 'Bubblegum', NULL, 'Berlin', 'Berlin', 'Germany'),
    (9, 'Marceline', 'Abadeer', NULL, 'Munich', 'Bavaria', 'Germany'),
    (10, 'Simon', 'Petrikov', NULL, 'Paris', 'Ile-de-France', 'France'),

    -- Regular Show
    (11, 'Mordecai', 'Bluejay', NULL, 'Toronto', 'Ontario', 'Canada'),
    (12, 'Rigby', 'Raccoon', NULL, 'Toronto', 'Ontario', 'Canada'),
    (13, 'Benson', 'Dunwoody', NULL, 'Vancouver', 'British Columbia', 'Canada'),
    (14, 'Pops', 'Maellard', NULL, 'London', 'England', 'United Kingdom'),
    (15, 'Mitch', 'Sorrenstein', NULL, 'Manchester', 'England', 'United Kingdom'),

    -- Sesame Street
    (16, 'Big', 'Bird', NULL, 'New York', 'New York', 'United States'),
    (17, 'Cookie', 'Monster', NULL, 'New York', 'New York', 'United States'),
    (18, 'Oscar', 'The Grouch', NULL, 'London', 'England', 'United Kingdom'),
    (19, 'Count', 'Von Count', NULL, 'Lyon', 'Auvergne-Rhone-Alpes', 'France'),
    (20, 'Elmo', 'Monster', NULL, 'Tokyo', 'Tokyo', 'Japan'),

    -- The Muppets
    (21, 'Kermit', 'The Frog', NULL, 'Sydney', 'New South Wales', 'Australia'),
    (22, 'Miss', 'Piggy', NULL, 'Sydney', 'New South Wales', 'Australia'),
    (23, 'Fozzie', 'Bear', NULL, 'Melbourne', 'Victoria', 'Australia'),
    (24, 'Gonzo', 'The Great', NULL, 'Osaka', 'Osaka', 'Japan'),
    (25, 'Swedish', 'Chef', NULL, 'Stockholm', 'Stockholm', 'Sweden');

/*company record data*/
INSERT INTO companies (
    company_id,
    company_name,
    industry,
    founded_year,
    website
)
VALUES
    (1, 'Krusty Krab', 'Food Service', 1999, NULL),
    (2, 'Chum Bucket', 'Food Service', 2000, NULL),
    (3, 'Candy Kingdom Enterprises', 'Manufacturing', 1985, NULL),
    (4, 'The Park', 'Recreation', 1965, NULL),
    (5, 'Muppet Studios', 'Entertainment', 1976, NULL),
    (6, 'Sesame Street Workshop', 'Education', 1969, NULL),
    (7, 'Ice King Industries', 'Technology', 1992, NULL),
    (8, 'Cheeks Research Laboratories', 'Scientific Research', 2005, NULL),
    (9, 'Maellard Holdings', 'Real Estate', 1955, NULL),
    (10, 'Swedish Chef Catering', 'Hospitality', 1980, NULL);


/*employment data*/
INSERT INTO employment (
    employee_id,
    company_id,
    salary,
    hire_date
)
VALUES
    -- Krusty Krab
    (1, 1, 38000.00, '2019-05-15'),
    (2, 1, 28000.00, '2023-08-01'),
    (3, 1, 42000.00, '2015-03-12'),
    (4, 1, 125000.00, '1999-07-01'),

    -- Cheeks Research Laboratories
    (5, 8, 115000.00, '2018-06-10'),

    -- Candy Kingdom Enterprises
    (6, 3, 58000.00, '2021-04-15'),
    (7, 3, 62000.00, '2020-09-20'),
    (8, 3, 180000.00, '2008-01-10'),
    (9, 3, 85000.00, '2017-10-31'),

    -- Ice King Industries
    (10, 7, 135000.00, '2010-12-01'),

    -- The Park
    (11, 4, 36000.00, '2022-06-01'),
    (12, 4, 34000.00, '2022-06-01'),
    (13, 4, 78000.00, '2012-02-15'),

    -- Maellard Holdings
    (14, 9, 150000.00, '2005-01-01'),
    (15, 9, 55000.00, '2019-08-15'),

    -- Sesame Street Workshop
    (16, 6, 65000.00, '2014-03-01'),
    (17, 6, 48000.00, '2018-11-02'),
    (18, 6, 52000.00, '2016-07-15'),
    (19, 6, 95000.00, '2011-10-31'),
    (20, 6, 45000.00, '2023-02-01'),

    -- Muppet Studios
    (21, 5, 145000.00, '2009-05-09'),
    (22, 5, 165000.00, '2010-07-01'),
    (23, 5, 68000.00, '2017-04-01'),
    (24, 5, 72000.00, '2016-09-15'),

    -- Swedish Chef Catering
    (25, 10, 88000.00, '2013-01-20');

/*company location data*/
INSERT INTO company_locations (
    company_id,
    city,
    state,
    country
)
VALUES
    (1, 'Las Vegas', 'Nevada', 'United States'),
    (1, 'Chicago', 'Illinois', 'United States'),
    (1, 'Dallas', 'Texas', 'United States'),
    (2, 'Los Angeles', 'California', 'United States'),
    (2, 'Seattle', 'Washington', 'United States'),
    (3, 'Berlin', 'Berlin', 'Germany'),
    (3, 'Munich', 'Bavaria', 'Germany'),
    (3, 'Paris', 'Ile-de-France', 'France'),
    (4, 'Toronto', 'Ontario', 'Canada'),
    (4, 'Vancouver', 'British Columbia', 'Canada'),
    (5, 'Sydney', 'New South Wales', 'Australia'),
    (5, 'Melbourne', 'Victoria', 'Australia'),
    (5, 'Osaka', 'Osaka', 'Japan'),
    (6, 'New York', 'New York', 'United States'),
    (6, 'London', 'England', 'United Kingdom'),
    (6, 'Lyon', 'Auvergne-Rhone-Alpes', 'France'),
    (6, 'Tokyo', 'Tokyo', 'Japan'),
    (7, 'Paris', 'Ile-de-France', 'France'),
    (7, 'Seattle', 'Washington', 'United States'),
    (8, 'Dallas', 'Texas', 'United States'),
    (8, 'Boston', 'Massachusetts', 'United States'),
    (9, 'London', 'England', 'United Kingdom'),
    (9, 'Manchester', 'England', 'United Kingdom'),
    (10, 'Stockholm', 'Stockholm', 'Sweden'),
    (10, 'Copenhagen', NULL, 'Denmark');


/*management data*/
INSERT INTO management (
    employee_id,
    manager_id
)
VALUES
    -- Krusty Krab
    (1, 4),
    (2, 4),
    (3, 4),

    -- Candy Kingdom Enterprises
    (6, 8),
    (7, 8),
    (9, 8),

    -- The Park
    (11, 13),
    (12, 13),

    -- Maellard Holdings
    (15, 14),

    -- Sesame Street Workshop
    (16, 19),
    (17, 19),
    (18, 19),
    (20, 19),

    -- Muppet Studios
    (22, 21),
    (23, 21),
    (24, 21);

