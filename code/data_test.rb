require 'minitest/autorun'
require 'stringio'

class DataTest < Minitest::Test
  def test_data_rb_runs_without_errors
    output = capture_output do
      load File.join(__dir__, 'data.rb')
    end
    
    assert output.length > 0, "data.rb should produce output"
  end
  
  def test_data_rb_demonstrates_numbers
    output = capture_output do
      load File.join(__dir__, 'data.rb')
    end
    
    assert_match(/42/, output, "Should demonstrate integer numbers")
    assert_match(/3\.14/, output, "Should demonstrate floating point numbers")
  end
  
  def test_data_rb_demonstrates_math
    output = capture_output do
      load File.join(__dir__, 'data.rb')
    end
    
    assert_match(/8/, output, "Should demonstrate addition (5+3=8)")
    assert_match(/6/, output, "Should demonstrate subtraction (10-4=6)")
    assert_match(/42/, output, "Should demonstrate multiplication (6*7=42)")
  end
  
  def test_data_rb_demonstrates_strings
    output = capture_output do
      load File.join(__dir__, 'data.rb')
    end
    
    assert_match(/Hello/, output, "Should demonstrate strings")
    assert_match(/Ruby/, output, "Should demonstrate strings")
  end
  
  def test_data_rb_demonstrates_string_concatenation
    output = capture_output do
      load File.join(__dir__, 'data.rb')
    end
    
    assert_match(/Hello World/, output, "Should demonstrate string concatenation")
  end
  
  def test_data_rb_demonstrates_variables
    output = capture_output do
      load File.join(__dir__, 'data.rb')
    end
    
    assert_match(/Alice/, output, "Should demonstrate variables")
    assert_match(/25/, output, "Should demonstrate variables")
  end
  
  def test_data_rb_demonstrates_string_interpolation
    output = capture_output do
      load File.join(__dir__, 'data.rb')
    end
    
    assert_match(/My name is Alice/, output, "Should demonstrate combining strings and variables")
    assert_match(/25 years old/, output, "Should demonstrate string interpolation")
  end
  
  private
  
  def capture_output
    old_stdout = $stdout
    $stdout = StringIO.new
    yield
    $stdout.string
  ensure
    $stdout = old_stdout
  end
end
