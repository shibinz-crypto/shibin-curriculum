-- Bookings for an illustrative home services app. All names, dates and prices are invented for teaching.
CREATE TABLE bookings (
    booking_id    INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city          TEXT NOT NULL,
    area          TEXT,
    service       TEXT NOT NULL,
    booked_date   TEXT NOT NULL,
    visit_date    TEXT,
    status        TEXT NOT NULL,
    price         INTEGER NOT NULL,
    quantity      INTEGER NOT NULL,
    discount_pct  INTEGER NOT NULL,
    rating        INTEGER
);
BEGIN;
INSERT INTO bookings VALUES (5001, 'Harini Pillai', 'Hyderabad', 'Madhapur', 'Plumber Visit', '2025-12-15', '2025-12-17', 'Completed', 249, 3, 0, 5);
INSERT INTO bookings VALUES (5002, 'Jyoti Shah', 'Bengaluru', 'Whitefield', 'Bathroom Cleaning', '2025-12-19', '2025-12-26', 'Completed', 499, 1, 0, 5);
INSERT INTO bookings VALUES (5003, 'Jyoti Menon', 'Pune', 'Baner', 'Bathroom Cleaning', '2025-12-30', '2026-01-02', 'Completed', 499, 2, 10, NULL);
INSERT INTO bookings VALUES (5004, 'Jyoti Pillai', 'Mumbai', 'Powai', 'Salon at Home', '2025-12-31', '2025-12-31', 'Completed', 899, 1, 0, 5);
INSERT INTO bookings VALUES (5005, 'Deepak Joshi', 'Delhi', NULL, 'Plumber Visit', '2026-01-03', '2026-01-06', 'Completed', 249, 2, 0, 5);
INSERT INTO bookings VALUES (5006, 'Neha Joshi', 'Bengaluru', 'Indiranagar', 'Plumber Visit', '2026-01-05', '2026-01-09', 'Completed', 249, 2, 10, 5);
INSERT INTO bookings VALUES (5007, 'Imran Pillai', 'Hyderabad', 'Madhapur', 'Electrician Visit', '2026-01-06', '2026-01-08', 'Completed', 199, 1, 15, 5);
INSERT INTO bookings VALUES (5008, 'Imran Menon', 'Bengaluru', 'Whitefield', 'Pest Control', '2026-01-11', '2026-01-12', 'Completed', 1199, 1, 10, 3);
INSERT INTO bookings VALUES (5009, 'Manav Joshi', 'Mumbai', 'Andheri', 'Plumber Visit', '2026-01-14', '2026-01-19', 'Completed', 249, 1, 0, 5);
INSERT INTO bookings VALUES (5010, 'Manav Pillai', 'Delhi', 'Saket', 'Sofa Cleaning', '2026-01-17', '2026-01-19', 'Completed', 699, 2, 0, 4);
INSERT INTO bookings VALUES (5011, 'Lakshmi Shah', 'Bengaluru', 'Indiranagar', 'Salon at Home', '2026-01-19', '2026-01-19', 'Completed', 899, 1, 0, 5);
INSERT INTO bookings VALUES (5012, 'Esha Verma', 'Chennai', 'Velachery', 'Pest Control', '2026-01-21', '2026-01-28', 'Completed', 1199, 1, 0, 4);
INSERT INTO bookings VALUES (5013, 'Deepak Malhotra', 'Bengaluru', 'Whitefield', 'Electrician Visit', '2026-01-22', '2026-01-24', 'Completed', 199, 1, 15, 5);
INSERT INTO bookings VALUES (5014, 'Arjun Qureshi', 'Mumbai', 'Andheri', 'Pest Control', '2026-01-23', '2026-01-24', 'Completed', 1199, 1, 15, 5);
INSERT INTO bookings VALUES (5015, 'pallavi verma', 'Hyderabad', 'Kondapur', 'Salon at Home', '2026-01-27', '2026-01-30', 'Completed', 899, 3, 15, 5);
INSERT INTO bookings VALUES (5016, 'Kunal Shah', 'Mumbai', 'Powai', 'Plumber Visit', '2026-01-31', '2026-02-03', 'Completed', 249, 1, 0, NULL);
INSERT INTO bookings VALUES (5017, 'Gautam Sethi', 'Bengaluru', 'Indiranagar', 'Electrician Visit', '2026-02-05', '2026-02-10', 'Completed', 199, 1, 10, NULL);
INSERT INTO bookings VALUES (5018, '  Neha Malhotra ', 'Hyderabad', 'Madhapur', 'Electrician Visit', '2026-02-09', '2026-02-16', 'Completed', 199, 1, 5, NULL);
INSERT INTO bookings VALUES (5019, 'Imran Shah', 'mumbai', 'Andheri', 'AC Service', '2026-02-09', '2026-02-13', 'Completed', 599, 1, 0, 5);
INSERT INTO bookings VALUES (5020, 'Gautam Sethi', 'Pune', 'Baner', 'Salon at Home', '2026-02-15', NULL, 'Cancelled', 899, 2, 0, NULL);
INSERT INTO bookings VALUES (5021, 'Rohit Qureshi', 'Hyderabad', NULL, 'Sofa Cleaning', '2026-02-23', NULL, 'Cancelled', 699, 1, 0, NULL);
INSERT INTO bookings VALUES (5022, 'Imran Pillai', 'Bengaluru', 'Whitefield', 'AC Service', '2026-02-27', '2026-03-02', 'Completed', 599, 1, 10, NULL);
INSERT INTO bookings VALUES (5023, 'Gautam Qureshi', 'Mumbai', 'Andheri', 'Sofa Cleaning', '2026-02-27', '2026-02-28', 'Completed', 699, 3, 5, 3);
INSERT INTO bookings VALUES (5024, 'Kunal Ghosh', 'Mumbai', 'Andheri', 'Sofa Cleaning', '2026-03-01', '2026-03-04', 'Completed', 699, 1, 0, 3);
INSERT INTO bookings VALUES (5025, 'Arjun Ghosh', 'Hyderabad', 'Madhapur', 'Electrician Visit', '2026-03-02', '2026-03-06', 'Completed', 199, 1, 5, 5);
INSERT INTO bookings VALUES (5026, '  Sneha Shah ', 'Bengaluru', 'Indiranagar', 'Plumber Visit', '2026-03-02', '2026-03-06', 'Completed', 249, 1, 5, 3);
INSERT INTO bookings VALUES (5027, 'Sneha Qureshi', 'Chennai', NULL, 'Plumber Visit', '2026-03-04', '2026-03-11', 'Completed', 249, 3, 10, 4);
INSERT INTO bookings VALUES (5028, 'LAKSHMI MALHOTRA', 'Bengaluru', 'Indiranagar', 'AC Service', '2026-03-04', NULL, 'Cancelled', 599, 3, 10, NULL);
INSERT INTO bookings VALUES (5029, 'Rohit Malhotra', 'Pune', 'Baner', 'Bathroom Cleaning', '2026-03-05', '2026-03-05', 'Completed', 499, 1, 10, 5);
INSERT INTO bookings VALUES (5030, 'Sneha Pillai', 'Pune', 'Baner', 'Bathroom Cleaning', '2026-03-11', NULL, 'Cancelled', 499, 1, 0, NULL);
INSERT INTO bookings VALUES (5031, 'Rohit Sethi', 'Delhi', 'Saket', 'Electrician Visit', '2026-03-14', '2026-03-19', 'Completed', 199, 1, 0, 4);
INSERT INTO bookings VALUES (5032, 'Pallavi Shah', 'Hyderabad', 'Kondapur', 'AC Service', '2026-03-15', '2026-03-20', 'Completed', 599, 2, 15, 3);
INSERT INTO bookings VALUES (5033, 'Neha Iyer', 'Bengaluru', 'Indiranagar', 'Salon at Home', '2026-03-20', NULL, 'Cancelled', 899, 2, 0, NULL);
INSERT INTO bookings VALUES (5034, '  Kunal Qureshi ', 'Delhi', 'Dwarka', 'Sofa Cleaning', '2026-04-06', '2026-04-13', 'Completed', 699, 1, 10, 3);
INSERT INTO bookings VALUES (5035, 'Tarun Sethi', ' Bengaluru', 'Whitefield', 'Sofa Cleaning', '2026-04-10', '2026-04-12', 'Completed', 699, 1, 0, 3);
INSERT INTO bookings VALUES (5036, 'Manav Pillai', 'Mumbai', 'Andheri', 'Plumber Visit', '2026-04-17', '2026-04-18', 'Completed', 249, 3, 10, NULL);
INSERT INTO bookings VALUES (5037, 'Gautam Joshi', 'mumbai ', 'Andheri', 'Electrician Visit', '2026-04-18', '2026-04-18', 'Completed', 199, 1, 0, 3);
INSERT INTO bookings VALUES (5038, 'Tarun Verma', 'Hyderabad', 'Madhapur', 'Bathroom Cleaning', '2026-04-21', '2026-04-22', 'Completed', 499, 2, 10, NULL);
INSERT INTO bookings VALUES (5039, 'Sneha Iyer', 'Pune', 'Baner', 'Pest Control', '2026-04-29', NULL, 'Cancelled', 1199, 1, 10, NULL);
INSERT INTO bookings VALUES (5040, 'Harini Qureshi', 'Hyderabad', 'Madhapur', 'AC Service', '2026-04-30', '2026-05-01', 'Completed', 599, 1, 0, 4);
INSERT INTO bookings VALUES (5041, 'Bhavna  Shah', 'Chennai', 'Adyar', 'Electrician Visit', '2026-05-04', '2026-05-06', 'Completed', 199, 1, 10, 5);
INSERT INTO bookings VALUES (5042, 'Vivek Qureshi', 'Pune', 'Baner', 'AC Service', '2026-05-04', NULL, 'Cancelled', 599, 2, 5, NULL);
INSERT INTO bookings VALUES (5043, 'Jyoti Shah', 'Delhi', 'Saket', 'Sofa Cleaning', '2026-05-05', NULL, 'Cancelled', 699, 1, 0, NULL);
INSERT INTO bookings VALUES (5044, '  Aditi Shah ', 'Chennai', 'Velachery', 'Electrician Visit', '2026-05-05', '2026-05-06', 'Completed', 199, 1, 0, 3);
INSERT INTO bookings VALUES (5045, 'bhavna ghosh', 'Pune', 'Baner', 'AC Service', '2026-05-08', '2026-05-11', 'Completed', 599, 1, 0, 4);
INSERT INTO bookings VALUES (5046, 'Kunal Menon', 'delhi ', NULL, 'Bathroom Cleaning', '2026-05-09', '2026-05-16', 'Completed', 499, 2, 15, 4);
INSERT INTO bookings VALUES (5047, 'Bhavna  Qureshi', 'Chennai', 'Velachery', 'Bathroom Cleaning', '2026-05-10', '2026-05-14', 'Completed', 499, 3, 5, NULL);
INSERT INTO bookings VALUES (5048, 'Arjun Malhotra', 'Mumbai', 'Powai', 'AC Service', '2026-05-15', '2026-05-15', 'Completed', 599, 2, 0, 3);
INSERT INTO bookings VALUES (5049, 'Sneha Joshi', ' Bengaluru', 'Whitefield', 'AC Service', '2026-05-24', '2026-05-26', 'Completed', 599, 1, 15, 5);
INSERT INTO bookings VALUES (5050, 'Jyoti Malhotra', 'Pune', 'Baner', 'Sofa Cleaning', '2026-05-25', '2026-05-30', 'Completed', 699, 1, 5, 5);
INSERT INTO bookings VALUES (5051, 'Tarun Ghosh', 'Chennai', 'Velachery', 'Electrician Visit', '2026-05-28', '2026-05-29', 'Completed', 199, 1, 0, 5);
INSERT INTO bookings VALUES (5052, 'Tarun Menon', 'Pune', 'Baner', 'Pest Control', '2026-05-31', '2026-06-04', 'Completed', 1199, 1, 10, 5);
INSERT INTO bookings VALUES (5053, 'Tarun Verma', 'Hyderabad', 'Kondapur', 'Plumber Visit', '2026-06-01', '2026-06-06', 'Completed', 249, 1, 0, 5);
INSERT INTO bookings VALUES (5054, 'Tarun Menon', 'Mumbai', 'Powai', 'Salon at Home', '2026-06-03', '2026-06-04', 'Completed', 899, 2, 0, NULL);
INSERT INTO bookings VALUES (5055, 'Neha Iyer', 'bengaluru', 'Whitefield', 'Pest Control', '2026-06-11', '2026-06-14', 'Completed', 1199, 1, 0, 4);
INSERT INTO bookings VALUES (5056, 'Harini Verma', 'Pune', 'Baner', 'AC Service', '2026-06-12', '2026-06-13', 'Completed', 599, 2, 0, 4);
INSERT INTO bookings VALUES (5057, '  Omar Qureshi ', 'Hyderabad', 'Kondapur', 'Salon at Home', '2026-06-13', '2026-06-16', 'Completed', 899, 3, 0, 4);
INSERT INTO bookings VALUES (5058, 'Bhavna Sethi', 'Hyderabad', 'Kondapur', 'Sofa Cleaning', '2026-06-17', '2026-06-20', 'Completed', 699, 2, 15, 3);
INSERT INTO bookings VALUES (5059, 'Omar Malhotra', 'BENGALURU', 'Whitefield', 'Salon at Home', '2026-06-18', NULL, 'Cancelled', 899, 1, 5, NULL);
INSERT INTO bookings VALUES (5060, 'Lakshmi Ghosh', 'Delhi', 'Saket', 'Pest Control', '2026-06-21', '2026-06-26', 'Completed', 1199, 1, 0, 5);
INSERT INTO bookings VALUES (5061, 'Pallavi Iyer', 'Bengaluru', 'Indiranagar', 'Pest Control', '2026-06-21', '2026-06-24', 'Completed', 1199, 1, 0, 3);
INSERT INTO bookings VALUES (5062, 'Lakshmi Shah', 'Pune', 'Kothrud', 'Full Home Cleaning', '2026-06-21', '2026-06-24', 'Completed', 3499, 1, 0, 5);
INSERT INTO bookings VALUES (5063, 'Jyoti Joshi', 'DELHI', NULL, 'Plumber Visit', '2026-06-27', '2026-07-01', 'Completed', 249, 2, 0, 5);
INSERT INTO bookings VALUES (5064, 'Vivek Sethi', 'Hyderabad', 'Kondapur', 'Bathroom Cleaning', '2026-06-30', '2026-07-01', 'Completed', 499, 1, 15, 4);
INSERT INTO bookings VALUES (5065, 'Harini Sethi', 'Hyderabad', 'Kondapur', 'Electrician Visit', '2026-07-06', '2026-07-11', 'Completed', 199, 1, 0, NULL);
INSERT INTO bookings VALUES (5066, 'Tarun Ghosh', ' Delhi', 'Saket', 'Plumber Visit', '2026-07-07', '2026-07-08', 'Completed', 249, 2, 5, 5);
INSERT INTO bookings VALUES (5067, 'Neha Malhotra', 'hyderabad', 'Kondapur', 'AC Service', '2026-07-11', '2026-07-15', 'Completed', 599, 2, 0, 5);
INSERT INTO bookings VALUES (5068, 'Kunal Sethi', 'Hyderabad', 'Kondapur', 'Electrician Visit', '2026-07-12', '2026-07-19', 'Completed', 199, 3, 15, NULL);
INSERT INTO bookings VALUES (5069, 'Neha Malhotra', 'Chennai', 'Adyar', 'Sofa Cleaning', '2026-07-13', '2026-07-14', 'Completed', 699, 2, 5, NULL);
INSERT INTO bookings VALUES (5070, 'Lakshmi Menon', 'mumbai ', 'Andheri', 'Plumber Visit', '2026-07-17', '2026-07-24', 'Completed', 249, 1, 0, 4);
INSERT INTO bookings VALUES (5071, '  Omar Sethi ', 'Hyderabad', 'Madhapur', 'Bathroom Cleaning', '2026-07-17', '2026-07-18', 'Completed', 499, 1, 0, 5);
INSERT INTO bookings VALUES (5072, 'Tarun Sethi', 'MUMBAI', 'Andheri', 'Sofa Cleaning', '2026-07-20', NULL, 'Cancelled', 699, 2, 15, NULL);
INSERT INTO bookings VALUES (5073, 'Manav Malhotra', 'Delhi', 'Saket', 'Full Home Cleaning', '2026-07-21', '2026-07-25', 'Completed', 3499, 1, 0, NULL);
INSERT INTO bookings VALUES (5074, 'Arjun Ghosh', 'Hyderabad', 'Madhapur', 'Sofa Cleaning', '2026-07-25', '2026-07-26', 'Completed', 699, 1, 15, 3);
INSERT INTO bookings VALUES (5075, 'Kunal Iyer', 'mumbai ', 'Powai', 'AC Service', '2026-07-27', '2026-07-29', 'Completed', 599, 3, 15, 5);
INSERT INTO bookings VALUES (5076, 'Vivek Shah', 'HYDERABAD', 'Kondapur', 'Pest Control', '2026-07-28', '2026-07-30', 'Completed', 1199, 1, 15, 4);
INSERT INTO bookings VALUES (5077, 'Esha Iyer', 'Chennai', 'Velachery', 'Pest Control', '2026-08-05', NULL, 'Cancelled', 1199, 1, 0, NULL);
INSERT INTO bookings VALUES (5078, 'Neha Malhotra', 'Hyderabad', 'Madhapur', 'Full Home Cleaning', '2026-08-05', '2026-08-07', 'Completed', 3499, 1, 10, NULL);
INSERT INTO bookings VALUES (5079, 'Bhavna Qureshi', 'Hyderabad', 'Kondapur', 'Electrician Visit', '2026-08-07', '2026-08-07', 'Completed', 199, 3, 5, 4);
INSERT INTO bookings VALUES (5080, 'Pallavi Verma', 'Mumbai', 'Andheri', 'Plumber Visit', '2026-08-08', '2026-08-10', 'Completed', 249, 3, 10, 5);
INSERT INTO bookings VALUES (5081, 'Kunal Iyer', 'Chennai', 'Velachery', 'Bathroom Cleaning', '2026-08-10', '2026-08-13', 'Completed', 499, 2, 0, 4);
INSERT INTO bookings VALUES (5082, 'Arjun Menon', 'Delhi', 'Saket', 'Plumber Visit', '2026-08-11', '2026-08-20', 'Completed', 249, 2, 5, 3);
INSERT INTO bookings VALUES (5083, 'usha verma', 'Mumbai', 'Powai', 'AC Service', '2026-08-11', '2026-08-18', 'Completed', 599, 1, 5, 5);
INSERT INTO bookings VALUES (5084, 'Arjun Joshi', 'Delhi', NULL, 'Full Home Cleaning', '2026-08-11', '2026-08-14', 'Completed', 3499, 1, 0, 5);
INSERT INTO bookings VALUES (5085, 'Esha Pillai', 'Hyderabad', 'Kondapur', 'Sofa Cleaning', '2026-08-14', '2026-08-17', 'Completed', 699, 1, 15, 3);
INSERT INTO bookings VALUES (5086, 'Jyoti Qureshi', 'Bengaluru', 'Whitefield', 'Sofa Cleaning', '2026-08-18', '2026-08-21', 'Completed', 699, 1, 0, 5);
INSERT INTO bookings VALUES (5087, 'Jyoti Qureshi', 'Delhi', 'Dwarka', 'Plumber Visit', '2026-08-19', '2026-08-26', 'Completed', 249, 1, 0, 3);
INSERT INTO bookings VALUES (5088, 'Lakshmi Sethi', 'Hyderabad', 'Madhapur', 'Salon at Home', '2026-08-25', '2026-08-26', 'Completed', 899, 2, 0, 4);
INSERT INTO bookings VALUES (5089, 'Arjun Qureshi', 'Bengaluru', 'Whitefield', 'Electrician Visit', '2026-08-29', '2026-09-05', 'Completed', 199, 1, 0, 3);
INSERT INTO bookings VALUES (5090, 'Pallavi Sethi', 'Hyderabad', 'Kondapur', 'Sofa Cleaning', '2026-08-30', '2026-09-04', 'Completed', 699, 3, 0, 5);
INSERT INTO bookings VALUES (5091, 'Lakshmi Pillai', 'bengaluru', 'Whitefield', 'Electrician Visit', '2026-09-01', '2026-09-02', 'Completed', 199, 1, 10, 5);
INSERT INTO bookings VALUES (5092, 'Lakshmi Malhotra', 'Pune', 'Kothrud', 'Salon at Home', '2026-09-07', '2026-09-12', 'Completed', 899, 2, 5, 3);
INSERT INTO bookings VALUES (5093, 'Arjun Joshi', 'Mumbai', NULL, 'AC Service', '2026-09-09', '2026-09-10', 'Completed', 599, 1, 5, 5);
INSERT INTO bookings VALUES (5094, 'Harini Menon', 'Mumbai', 'Powai', 'Pest Control', '2026-09-16', '2026-09-19', 'Completed', 1199, 1, 5, 4);
INSERT INTO bookings VALUES (5095, 'Kunal Menon', 'mumbai', 'Andheri', 'Pest Control', '2026-09-21', '2026-09-28', 'Completed', 1199, 1, 0, NULL);
INSERT INTO bookings VALUES (5096, 'JYOTI GHOSH', 'Bengaluru', 'Indiranagar', 'Plumber Visit', '2026-09-22', NULL, 'Cancelled', 249, 3, 15, NULL);
INSERT INTO bookings VALUES (5097, 'Imran Iyer', 'Bengaluru', NULL, 'Bathroom Cleaning', '2026-09-24', '2026-09-26', 'Completed', 499, 1, 5, 3);
INSERT INTO bookings VALUES (5098, 'Vivek Malhotra', 'Chennai', 'Velachery', 'Bathroom Cleaning', '2026-09-29', '2026-09-30', 'Completed', 499, 2, 5, 5);
INSERT INTO bookings VALUES (5099, 'Manav Ghosh', 'CHENNAI', 'Velachery', 'Full Home Cleaning', '2026-10-01', NULL, 'Cancelled', 3499, 1, 10, NULL);
INSERT INTO bookings VALUES (5100, 'Harini Sethi', 'Hyderabad', NULL, 'Plumber Visit', '2026-10-02', '2026-10-10', 'Completed', 249, 3, 0, 4);
INSERT INTO bookings VALUES (5101, 'JYOTI QURESHI', 'HYDERABAD', 'Madhapur', 'Plumber Visit', '2026-10-04', '2026-10-08', 'Completed', 249, 1, 0, 3);
INSERT INTO bookings VALUES (5102, 'Manav Pillai', 'Pune', 'Kothrud', 'Full Home Cleaning', '2026-10-06', '2026-10-07', 'Completed', 3499, 1, 15, 3);
INSERT INTO bookings VALUES (5103, 'Bhavna Sethi', 'Delhi', 'Saket', 'Pest Control', '2026-10-09', '2026-10-12', 'Completed', 1199, 1, 15, NULL);
INSERT INTO bookings VALUES (5104, 'Lakshmi Iyer', 'Bengaluru', 'Whitefield', 'Full Home Cleaning', '2026-10-10', '2026-10-14', 'Completed', 3499, 1, 10, 4);
INSERT INTO bookings VALUES (5105, 'Harini Menon', 'MUMBAI', 'Powai', 'AC Service', '2026-10-12', '2026-10-14', 'Completed', 599, 1, 0, 3);
INSERT INTO bookings VALUES (5106, 'Jyoti Sethi', 'Bengaluru', 'Indiranagar', 'Electrician Visit', '2026-10-29', '2026-11-03', 'Completed', 199, 2, 10, NULL);
INSERT INTO bookings VALUES (5107, 'Harini Verma', 'Bengaluru', 'Whitefield', 'Full Home Cleaning', '2026-11-03', '2026-11-04', 'Completed', 3499, 1, 15, NULL);
INSERT INTO bookings VALUES (5108, 'Tarun Ghosh', 'Pune', NULL, 'Salon at Home', '2026-11-06', '2026-11-07', 'Completed', 899, 2, 5, 5);
INSERT INTO bookings VALUES (5109, 'Pallavi Shah', 'Hyderabad', 'Kondapur', 'Bathroom Cleaning', '2026-11-11', '2026-11-14', 'Completed', 499, 2, 15, 4);
INSERT INTO bookings VALUES (5110, 'Omar Qureshi', 'Pune', 'Kothrud', 'Electrician Visit', '2026-11-11', '2026-11-15', 'Completed', 199, 1, 15, 4);
INSERT INTO bookings VALUES (5111, 'Deepak Iyer', 'Bengaluru', 'Whitefield', 'AC Service', '2026-11-12', '2026-11-13', 'Completed', 599, 3, 15, 5);
INSERT INTO bookings VALUES (5112, 'Omar Ghosh', 'Pune', 'Kothrud', 'Salon at Home', '2026-11-15', '2026-11-20', 'Completed', 899, 2, 5, 4);
INSERT INTO bookings VALUES (5113, 'jyoti shah', 'hyderabad ', 'Kondapur', 'Bathroom Cleaning', '2026-11-18', '2026-11-20', 'Completed', 499, 2, 0, 4);
INSERT INTO bookings VALUES (5114, 'Bhavna Iyer', 'Pune', 'Baner', 'Full Home Cleaning', '2026-11-20', '2026-11-21', 'Completed', 3499, 1, 15, NULL);
INSERT INTO bookings VALUES (5115, 'Gautam Shah', 'hyderabad', 'Kondapur', 'Sofa Cleaning', '2026-11-21', '2026-11-26', 'Completed', 699, 2, 0, 4);
INSERT INTO bookings VALUES (5116, 'Omar Joshi', 'Pune', 'Kothrud', 'Electrician Visit', '2026-11-21', '2026-11-24', 'Completed', 199, 2, 15, 4);
INSERT INTO bookings VALUES (5117, 'omar menon', 'Chennai', 'Velachery', 'Full Home Cleaning', '2026-11-22', '2026-11-27', 'Completed', 3499, 1, 10, 5);
INSERT INTO bookings VALUES (5118, '  Vivek Qureshi ', 'MUMBAI', 'Andheri', 'Sofa Cleaning', '2026-11-23', '2026-11-26', 'Completed', 699, 1, 10, 4);
INSERT INTO bookings VALUES (5119, 'Usha Verma', 'Mumbai', 'Andheri', 'AC Service', '2026-11-25', '2026-12-02', 'Completed', 599, 1, 0, 4);
INSERT INTO bookings VALUES (5120, 'Neha Verma', ' Mumbai', 'Andheri', 'Plumber Visit', '2026-11-26', '2026-11-29', 'Completed', 249, 2, 10, NULL);
INSERT INTO bookings VALUES (5121, 'Jyoti Iyer', 'Delhi', 'Dwarka', 'Pest Control', '2026-11-27', NULL, 'Pending', 1199, 1, 0, NULL);
INSERT INTO bookings VALUES (5122, 'NEHA QURESHI', 'pune ', 'Kothrud', 'Full Home Cleaning', '2026-12-02', NULL, 'Pending', 3499, 1, 15, NULL);
INSERT INTO bookings VALUES (5123, 'Manav Menon', 'hyderabad ', 'Madhapur', 'Pest Control', '2026-12-04', NULL, 'Pending', 1199, 1, 0, NULL);
INSERT INTO bookings VALUES (5124, 'omar malhotra', 'Chennai', 'Velachery', 'Sofa Cleaning', '2026-12-07', NULL, 'Pending', 699, 2, 0, NULL);
INSERT INTO bookings VALUES (5125, 'Tarun Sethi', 'Pune', 'Baner', 'Bathroom Cleaning', '2026-12-09', NULL, 'Pending', 499, 2, 0, NULL);
INSERT INTO bookings VALUES (5126, 'Sneha Shah', ' Pune', 'Baner', 'Electrician Visit', '2026-12-10', NULL, 'Pending', 199, 1, 5, NULL);
INSERT INTO bookings VALUES (5127, 'Vivek Ghosh', ' Chennai', 'Velachery', 'AC Service', '2026-12-11', NULL, 'Pending', 599, 1, 0, NULL);
INSERT INTO bookings VALUES (5128, 'Bhavna Qureshi', 'Chennai', 'Adyar', 'Bathroom Cleaning', '2026-12-12', NULL, 'Pending', 499, 1, 10, NULL);
INSERT INTO bookings VALUES (5129, 'Jyoti Pillai', 'Mumbai', 'Powai', 'Sofa Cleaning', '2026-12-13', NULL, 'Pending', 699, 3, 5, NULL);
INSERT INTO bookings VALUES (5130, 'Pallavi Pillai', 'Hyderabad', NULL, 'Plumber Visit', '2026-12-14', NULL, 'Pending', 249, 1, 15, NULL);
COMMIT;
