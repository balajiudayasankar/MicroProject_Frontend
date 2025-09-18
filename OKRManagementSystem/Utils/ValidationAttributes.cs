// Utils/ValidationAttributes.cs
using System.ComponentModel.DataAnnotations;

namespace OKRManagementSystem.Utils.ValidationAttributes
{
    // Custom attribute to validate percentage sum equals 100
    public class PercentageSumAttribute : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            if (value is IEnumerable<decimal> percentages)
            {
                var sum = percentages.Sum();
                return Math.Abs(sum - 100m) < 0.01m;
            }
            return false;
        }

        public override string FormatErrorMessage(string name)
        {
            return $"The sum of {name} must equal exactly 100%.";
        }
    }

    // Custom attribute to validate future date
    public class FutureDateAttribute : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            if (value is DateTime dateTime)
            {
                return dateTime.Date >= DateTime.UtcNow.Date;
            }
            return true; // Allow null values, use Required attribute separately
        }

        public override string FormatErrorMessage(string name)
        {
            return $"{name} must be today or a future date.";
        }
    }

    // Custom attribute to validate date range
    public class DateRangeAttribute : ValidationAttribute
    {
        private readonly string _startDateProperty;

        public DateRangeAttribute(string startDateProperty)
        {
            _startDateProperty = startDateProperty;
        }

        protected override ValidationResult IsValid(object value, ValidationContext validationContext)
        {
            var endDate = (DateTime)value;
            var startDateProperty = validationContext.ObjectType.GetProperty(_startDateProperty);
            var startDate = (DateTime)startDateProperty.GetValue(validationContext.ObjectInstance);

            if (endDate < startDate)
            {
                return new ValidationResult($"End date must be on or after the start date.");
            }

            return ValidationResult.Success;
        }
    }

    // Custom attribute to validate positive numbers
    public class PositiveNumberAttribute : ValidationAttribute
    {
        private readonly bool _allowZero;

        public PositiveNumberAttribute(bool allowZero = true)
        {
            _allowZero = allowZero;
        }

        public override bool IsValid(object value)
        {
            if (value is decimal decimalValue)
            {
                return _allowZero ? decimalValue >= 0 : decimalValue > 0;
            }
            if (value is int intValue)
            {
                return _allowZero ? intValue >= 0 : intValue > 0;
            }
            return false;
        }

        public override string FormatErrorMessage(string name)
        {
            return _allowZero ? $"{name} must be zero or positive." : $"{name} must be positive.";
        }
    }

    // Custom attribute to validate email domain
    public class EmailDomainAttribute : ValidationAttribute
    {
        private readonly string[] _allowedDomains;

        public EmailDomainAttribute(params string[] allowedDomains)
        {
            _allowedDomains = allowedDomains;
        }

        public override bool IsValid(object value)
        {
            if (value is string email && !string.IsNullOrEmpty(email))
            {
                var domain = email.Split('@').LastOrDefault()?.ToLower();
                return _allowedDomains.Length == 0 || _allowedDomains.Contains(domain);
            }
            return true;
        }

        public override string FormatErrorMessage(string name)
        {
            return $"{name} must be from an allowed domain: {string.Join(", ", _allowedDomains)}.";
        }
    }

    // Custom attribute to validate percentage range
    public class PercentageRangeAttribute : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            if (value is decimal percentage)
            {
                return percentage >= 0 && percentage <= 100;
            }
            return false;
        }

        public override string FormatErrorMessage(string name)
        {
            return $"{name} must be between 0 and 100 percent.";
        }
    }

    // Custom attribute to validate no HTML content
    public class NoHtmlAttribute : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            if (value is string text)
            {
                return !text.Contains('<') && !text.Contains('>');
            }
            return true;
        }

        public override string FormatErrorMessage(string name)
        {
            return $"{name} cannot contain HTML tags.";
        }
    }
}