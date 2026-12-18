/**
 * 
 * @param {Number} year
 * @returns {Boolean} 
 */
export const isLeap = (year) =>
  (year % 400 === 0) || (!(year % 100 === 0) && (year % 4 === 0));
