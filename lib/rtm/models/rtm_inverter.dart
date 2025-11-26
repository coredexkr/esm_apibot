
class RtmInverter {
	final int		no;
	final bool 	run;
	final int 	pwr;
	final int 	day;
	final int 	yld;

	RtmInverter({
		required this.no,
		required this.run,
		required this.pwr,
		required this.day,
		required this.yld,
	});

	Map<String, dynamic> toJson() => {
		'no':	 no,
		'run': run,
		'pwr': pwr,
		'day': day,
		'yld': yld,
	};
}
