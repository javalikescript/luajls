-- This class provides a stream handler writing to a file descriptor.
-- @module jls.io.streams.FileDescriptorStreamHandler
-- @pragma nostrip

-- A FileDescriptorStreamHandler class.
-- @type FileDescriptorStreamHandler
return require('jls.lang.class').create('jls.io.StreamHandler', function(fileDescriptorStreamHandler, super)

  -- Creates a @{StreamHandler} with a file descriptor.
  -- @tparam FileDescriptor fd the file descriptor to use to write the stream data
  -- @function FileDescriptorStreamHandler:new
  function fileDescriptorStreamHandler:initialize(fd)
    super.initialize(self)
    self.fd = fd
  end

  function fileDescriptorStreamHandler:getFileDescriptor()
    return self.fd
  end

  function fileDescriptorStreamHandler:onData(data)
    if data then
      return self.fd:write(data)
    else
      return self.fd:close()
    end
  end

  function fileDescriptorStreamHandler:close()
    self.fd:close()
  end

end)

