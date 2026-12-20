
<html>
   <head>
      <title>
         Time Converter App
      </title>

      <style>
         * {
            font-size:40px;
            text-align:center;
         }

         body {
            background-color:azure;
         }
         
      </style>
   </head>

   <body>
      <h1> Time Converter App </h1>

      <form>
         <label> Time </label>
         <br/>
         <input type="number"
                name="time"
                placeholder="Enter Time"
                required
         />
         <br/><br/>
         <label> Select Source </label>
         <select name = "src">
            <option value="hr"> Hour </option>
            <option value="mi"> Minute </option>
            <option value="ss"> Second </option>
         </select>
         <label> Select Destination </label>
         <select name = "dest">
            <option value="hr"> Hour </option>
            <option value="mi"> Minute </option>
            <option value="ss"> Second </option>
          </select>

         <input type="submit"
                value="Convert"
                name="btn"
         />

      </form>


      <%
         if (request.getParameter("btn") != null)
         {
            try
            {
               int time = Integer.parseInt(request.getParameter("time"));
               String src = request.getParameter("src");
               String dest = request.getParameter("dest");

               int ans = 0;
               String msg = "";
               if (src.equals("hr"))
               {
                   if (dest.equals("hr"))
                   {
                      ans = time;
                      msg = time + " in hr = " + ans + "in hr";
                      out.println(msg);
                   }
                   else if (dest.equals("mi"))
                   {
                      ans = time * 60;
                      msg = time + " in hr = " + ans + "in minute";
                      out.println(msg);
                   }
                   else if (dest.equals("ss"))
                   {
                      ans = time * 60 * 60;
                      msg = time + " in hr = " + ans + "in second";
                      out.println(msg);
                   }
                }
              }
              catch(NumberFormatException e)
              {
                  out.println("time should be in integer only");

            }
         }
      %>


   </body>
</html>
