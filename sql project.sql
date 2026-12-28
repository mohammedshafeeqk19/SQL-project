use cars;
select * from audi;
  # business  questions
 
# Total number of cars?
  select count(*) as total_cars from audi;
  
# Different audi models?
  select distinct model from audi;
  
# Average car price?
  select avg(price) as avg_price from audi;
  
# highest car price ?
  select* from audi order by price desc limit 25;
  
#lowest car price?
   select* from audi order by price asc limit 5;
   
# number of cars by  model?
   select model ,count(*)as total_cars
   from audi 
   group by model 
   order by total_cars desc;

# average price by model?
    select model, avg(price) as avg_price
    from audi
    group by model
    order by avg_price desc;

# popular transmission type?
    select transmission ,count(*) as count_cars
    from audi
    group by transmission
    order by count_cars desc;
    
#  cars by fuel type count?
    select fueltype , count(*)as fueltype_cars
    from audi 
    group by fueltype;

# cars by manufacturing year?
    select year,count(*)as year_count
    from audi 
    group by year
    order by year_count desc;
    
# Average mileage  by model
    select model , avg(mileage)as avg_mileage
    from audi 
    group by model
    order by avg_mileage;
    
# Fueltype with highest average price?
    select fueltype, avg(price) as avg_price
    from audi
    group by fueltype
    order by avg_price
    desc limit 3;
    
    
# model with average price above 20000?
	select model,avg(price) as avg_price
    from audi
    group by model
    having avg(price) >20000;
    
    
# top five expencive cars ?
    select model,year,price,mileage
    from audi
    order by price desc
    limit 5;
    
    
# Average price by year
   select year, avg(price) as year_price
   from audi
   group by year
   order by year;
   
   #Key business insights
   
  # Most popular Audi model
# Audi A3 has the highest number of cars (1,929).
 #Audi Q3 comes second (1,417).
# Audi A4 comes third (1,381).
    
   # Most expensive Audi model
#Audi R8 has the highest average price (145000).
#Audi Q8 has the second-highest average price (139000).


   #transmission analysis
# Manual: 4,369 cars.
# Semi-Automatic: 3,591 cars.
#Automatic: 2,708 cars.


    #Mileage analysis
# Average mileage is 24,827 miles.
# Audi Q8 has the lowest average mileage (6,412 miles).
# Audi A6 has an average mileage of 35,006 miles.


#Manufacturing year analysis
  # 2019 has the highest number of cars (3,197).
  # 2016 has 1,964 cars.
  # 2017 has 1,935 cars.
  
#Final project conclusion
#1. Audi A3 is the most frequently listed model.
#2. Audi R8 has the highest average price.
#3. Diesel is the most common fuel type.
#4. Manual transmission is the most common transmission.
#5. The 2019 manufacturing year has the highest number of listings.
#6. Mileage and vehicle age are useful factors when comparing car prices.