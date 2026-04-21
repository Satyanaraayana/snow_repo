
--Calculate PF
        {% macro calculate_pf(basic) %}
            ROUND({{ basic }} * 0.12, 2)
        {% endmacro %}

--Calculate Tax
        {% macro calculate_tax(salary) %}
            CASE 
                WHEN {{ salary}} <= 25000 THEN 0
                WHEN {{ salary }} <= 50000 THEN {{ salary }} * 0.10
                ELSE {{ salary }} * 0.20
            END
        {% endmacro %}

--Calculate gratuity
        {% macro calculate_gratuity(basic, da, years) %}
            CASE 
                WHEN {{ years }} >= 5 
                THEN ROUND((15 * ({{ basic }} + {{ da }}) * {{ years }}) / 26, 2)
                ELSE 0
            END
        {% endmacro %}