Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798550201;
	b=Pg+JwJuLe7kFmoPXRSNC/vgkG10Hwi3MuXTFTJPKLGiHE2reWJOosD7izyfaIk8R3f67
	 IKjpj0J8+zxJlJTt7VAqXczdg3UYJ6WM+p6drDfAqweCiA3P924afxNZgerXXAv+WlNKO
	 0sIb+WTcusnkqwbxxldZONWyX7G83fZZ1d/N/jeeXe5nS8vhVbEt7H92hTEtQRSqKOoyc
	 2VIzOX8ykW9cEjyQ+kE8E+PdiWRyk7tJteTrcQ5rXuYHgdPIfL53Yz6olqlvscWxcPHtO
	 BWE1s8YOnuzIsx0QWPowS08M0PlffJmrp0KvTi0nHlHRgZLITehCAyjiMDPun8byLAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550201;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=u5jFR5txhsEe60vIZOc8ZNTVLCx4YUZewmWk8IB77E8=;
	b=rzuUabew0ic1oX2HML1Tb8qOnFUntxAqIdE529QFFvhQxgThI7AOhlJZktMAQzS3m9QU
	 2UuXnuelaRnuT2OD9bn2MU651CDeFioLXzlC2qm+H7ns/+dQqmJYLIUPcDDwuNgjQrmXM
	 sLxSKP/vHBDCKiNrouNJxT+W1w/oxHzckayuhoyzGfAonChyziAdXeaXW+p7I4OgFm4tx
	 JN9hTkpIQ3T9HU6mnES5Cy90vkVsl6yvhledBvVBW/waf4+bv+IVwRpGReyXAflzWqC9Q
	 yrmvNnTqzjlVFDOdr+RvxdnCLm1NeV8K/a+q4H0n33cTCTQRJfj7Lt8Bu54Xary7QlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rQ26U2co;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.32
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011032.outbound.protection.outlook.com [52.103.39.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB302606A330;
	Tue, 29 Dec 2026 13:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB302606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rQ26U2co
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sAViN/+qIAhNI//ZBx5tKkL4fJUUUCPHbs8rU1cqJxtRIGNhnPPzmL43FppkYxt1tMXkR04ROrO9es3LA4jQw23uv9yuTdEQmz6JoZUi3Ihdzh8yd4UXk7RYDuSY8glvW7i02663krdJGPv037rnV1vpOlOdPaQnkq3IxFgSjXqvNqd/TNIMSmsA+RakQg90SdsdNxCqVs8Wkk6OORsYfHhuZBbZhh7IERtIQSl9uY6+eTzj6Egpb1U3CVYE0lG4AK/W6UtDx7V+EWR30KeWcACUVBKnwd56HFWHJuViRBlRrzWqGBGvl++FW6jwSN/UrkVgBHzRu+eEb6hxQzm8Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u5jFR5txhsEe60vIZOc8ZNTVLCx4YUZewmWk8IB77E8=;
 b=E8J2rr5QbUXeo462gnGJRqopzZ/3nARinlE8tykkldRF4i36FZQBLNp2IKBrRTRLD7HkpD0QPKtWCtXO4vygMYEHjecfo/JR5tir+xrYNIrOt2Vp4OkLtuYt/oTkQJ6ENTwIm/xuNiGUS/alM1sZHpz0BNvOu3UsO9YlVMos2o+NGpmxexrvOQIqDX//g6Sir0hj7HXUX+AO3I8e31gnAUhHOWUv913tN+0mwNgvBFiRHWNkkZoah6YqQbMiFmdkS7zwGi3NtJFPVT4PfXL6fuEFPGokfvSZnZs2d64uJZFFbIDzNVgVJLa1zRBd/xjXTusfCbkKBiHMC9JoPEDIig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u5jFR5txhsEe60vIZOc8ZNTVLCx4YUZewmWk8IB77E8=;
 b=rQ26U2co9czoVdVAwWvi0IZotSas4aUHbS8mHWxWsIpPbB+B0ijWUsFt4bQSMvDyRviwvnvVu1YC0DfcotA0ZCHcq4pFGcTXmiTmyg5OqOHYBSLtaKj7rRMJ3WL4qsgVR5Y7UnZ3vvYozU22Bh+oLR9kB3lkyoYRKwzL+ZorvNvOjRh2EjzsIV5izGAv451nCa4HER00oE1GqP1yGC8lIgIA1IEBDkj0pedZ3IlDhSK7/5L/Cye3W1ph5F0tAuKC2aLkfi/XRQY3stX0T9sw4E3gBd+0S0v88ER+ghqeMZ1+8CR2K0XPF0fWFLreU+0byJrOl4uv2//fXRFbX4IJTw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by MMZP194MB579803.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec
 2026 13:16:38 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:16:38 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
CC: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: do not make configfs attributes
 world-writable
Thread-Topic: [PATCH] usb: gadget: uvc: do not make configfs attributes
 world-writable
Thread-Index: AQHdl5bV0fAdFSqfgECuoryyVWOWGA==
Date: Tue, 29 Dec 2026 13:16:38 +0000
Message-ID:
 <DU4P194MB2971E474E104D5A2EEBF60F6A721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <20261223-usb-uvc-configfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk>
 <20261228091743.21909-1-tkdkei@outlook.jp>
In-Reply-To: <20261228091743.21909-1-tkdkei@outlook.jp>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|MMZP194MB579803:EE_
x-ms-publictraffictype: Email
client-request-id: 2237d43a-3681-4ede-abe5-5d271e0c557d
request-id: 20174db8-305d-4338-d51d-08df65adf86a
x-ms-office365-filtering-correlation-id: 20174db8-305d-4338-d51d-08df65adf86a
x-ms-exchange-slblob-mailprops:
 hQngCdii+CaXRI1QpKWdRyX2ytSc3g6j2rGY9VvJbempNag3K950WCOt7cuNvLT3UF9TAi5YfAwpV+DeNf086oE5UpNMBI9siX9ENXjjM8Uxo9t69zodBnPjiOSmq6eMuy9onkOBP4RLb948g+G4pZwuf+AdYyfoDL85429zFZXEmqEmX1X2Zv4Ph6IQlpu12viQzwCMjks1PfHPkMmVv8IyJtl+KfYM6YxitqHbKUq5KdOCH1vq/28pmvjKqrS3JiW2hbtrTAEh9wi5ouE31VfaKZsaGqMfaXbpfZNEG9GWLArvIt99J5llUzfdxFsMnB6UlODER2CinGrOK6PrgL0j9kVvTjhfn2uPiZaHjM9/SJGH9KvKbuZXl8Opz/Job8bcCVHDCKP6jpDE/5AXa6ZGPmO7weWMgjdqFcX8Klvp891taZwFcvYqgYKYwTJ/426cX6jTBtaAuPX29sUvwmTSa0/f0NPeGMcSKqwbT4PQLIIRQFgiS7Ns3/kqhpx0IsP6kmyPWMK4vCYgGN+8Qtc4oISpeyOpflUVQZyM902AbQa1GoYn76WHvA8yVPWpJSymqGeoN2L4qKp6Iz9kV80BCOaEieSVosBb2nVYIvmQMY3mq5jl9BnI5rxlD+AGIuQxQlEawjs0ZErNLm2sLac6yLdG0hVSosIlFOOoce4zsjURsDyf6w==
x-microsoft-antispam:
 BCL:0;ARA:14566002|24121999003|25031999004|22091999003|4140399003|25010399006|15080799012|24021099003|55001999006|37011999003|261223233016899003|39105399006|22141099003|38102599003|31061999003|8062599012|8060799015|19110799012|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?WlA0NFVTYTNFalhJcGZBTTJIeGpvTDF4WlE5amROTkRtS1FHWFpMZmFaSlg0?=
 =?utf-8?B?OXVtMkgwTGwwZ0QvemdQbks1NHd3ZVhTNytNSWFwS21pdHhXRE0vVURNbVJJ?=
 =?utf-8?B?OTVkTkdqTzlKQ0JlSERrL1d2VHVlZHR6WE44TkNxNyt3NnV5aW5xNEFNek0z?=
 =?utf-8?B?dzQwOXhXVm5vRjllendaYWc3WTlNY1RRSlh5N3RnQkdqTUNxNVdxcVpHb2pv?=
 =?utf-8?B?d3NsVkxMQUcvb0tBLzRMQll0SEIxR29HaHhubDluMmNZaU5Eang4WHM4eDZ0?=
 =?utf-8?B?dEhwalVPOGJjUDFzSkJmZlRhVTFHL014b2dETnZnWks1YUw1T045WDJCWUc3?=
 =?utf-8?B?T3RUVHdxWlZSWW9OUjdIRHp4UlRFVDFleG5QT0hIMHBxVExqMjI5STlneFhY?=
 =?utf-8?B?bVFkRjFEL1VrMTBEVjYyenFJckNBbW9QQnhMa1FiSDNXcmRyVGNiQVJPbWxV?=
 =?utf-8?B?Z2JpVXJHOXdXa3d5S09uNkhPaUNrR2tpNUNhRjNxRkNJZlJVckZDa1BOMlRj?=
 =?utf-8?B?d3I5MEs4dDVWclFIckJBeENhNEFOUUlkZ0hsVzFKR2ZYMFJJbzJHVjJJR0R2?=
 =?utf-8?B?bFdTK2J4VXRFQURxa1FPOHBKSC9DU3BHYUF0ZFhzdzIzUS9XdlJaR0pMbktX?=
 =?utf-8?B?UGxlUDRYQmcwVjlWRldTb3Bsc0VRdnYrV3BFMmJrYUVhZjc2dDVHMEtIWGFy?=
 =?utf-8?B?c3E3WkdXNFAxcy8vVEZhVEFBYnVuTGppNnN5M0NCWnhEakhwOFBZWTN5VmU1?=
 =?utf-8?B?Z2VoT2dYb3pEaE5xK25ITUIxSjFCSkVkdnpwUTd4OVNBeGZTMVRLWVRqT09T?=
 =?utf-8?B?eXpaNHMxMDlYeEJadTF3Yk5IMXJ5M1JuQVJqTHhGc295bmlFV1BJRWhxeUpv?=
 =?utf-8?B?eGtCNzV4ejY2ZEh6Tm1LclpZODZzdzIzVEFlUU5mWHpKcEFTTU5DNDhBakti?=
 =?utf-8?B?Wll6ZmtjT2h6SEdzL25IaGxkOWdTVUNONUVRQm8zWDV0MXpub21sMlU5WEZY?=
 =?utf-8?B?TnkvcU96N1JPMGdiY01NTVVBZUR1YnN0U3l5MWVZcnhjeEhuRTByVHdTSTM3?=
 =?utf-8?B?c3N2N1pMb3gya0d4VjlkcFVEZVU0OWQ5SXhHa1A1TWhXNVdaRHFvb3pzM1Vo?=
 =?utf-8?B?c3pucWJjUkNhVEQ1cnZDSUlVVnYzOFBranFVZGRzdlJicUE5VnpvUkNYNGZp?=
 =?utf-8?B?OTJEMU43RUJ3WHNSTjdTS0NDdHNib2EvWDlGLzN0cllYTmYwZEh6WDhsQmw5?=
 =?utf-8?B?WFdKMS81RkVNdzBESi9YSWlQZTljeEUza1FEemNpM1VNNzRTKzVFQ1RpODNC?=
 =?utf-8?B?YmZuLytJU1h6bk4wWTlCSlFNbkU4YklBTTgxMUN3N1VsR1lWZDFyVHV4d25J?=
 =?utf-8?B?WlY5K0FoeXZWUHBIeHZablptYUN3Rk4wNk55ekNrV3Iwd0dVMFhVZXNSRXN0?=
 =?utf-8?B?RUVIYXhXTS9OUTJWa3J3aXhSUUhGMER4bWFRMUdWd2M5TWpjYS95bFI0NjlI?=
 =?utf-8?B?ejdrNEhWbis1V2c4SUdrekg3Y1NSY3puTWsrb0FGc1AxeWY1QXBJY25RU0w0?=
 =?utf-8?B?RE1pdz09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OTIvWjNkY214VmpYb2lxdi9sMDJHZkNKVXVWNmQ0SlV3VVJaSG9UbEFuREh3?=
 =?utf-8?B?NXBuYXVwcHZ1YjloSEY5d2I2UStqZWltL0dHdjVFNmIxd1lnRzk0RWhqL3Zz?=
 =?utf-8?B?RUlaT1RGUG9XS2RpTDc4NjJMSG5RYk5Edi9kbjloc1E3VFRHcFlBTm10bnRM?=
 =?utf-8?B?TWR3WUFPQ2swUUhkMDlEL1d6ME93VFM3cDBPbEhvT1YyMzNmTUc2R1FSa0Qy?=
 =?utf-8?B?VkdTNnNxekZYVmpVZWdnODdWcURvUUFxa3RpNlFqRUxMbUlObGcxL1BKaFA1?=
 =?utf-8?B?UzZYSWVnQnNLdFBkTkJtZ2xMeTlmMHNHNTdUOUdnc0Y5cFhycUlkaEsyRjNu?=
 =?utf-8?B?WU42MXIrZHBSQWJFeUNPaFpacjYxWEg0TjR6cjREYWh5eFR0Slk1UERrZ0s0?=
 =?utf-8?B?RVlnN1JyNTZPajN4ZzQ4Ym5uWFFlYitBUm9MOWtFU3NyZnY3SFl4cEE5Tnd6?=
 =?utf-8?B?S3hDdGpaclRVelNNK21Ub3JqYlVJZ0RrN1hqTGx3eURnbEJhcUF5bDFzUGRl?=
 =?utf-8?B?M3VUYXk3aVBMdjZnWDVEMDR6NGZhV1NFS29TWVFhYlRkdFhaMmdrOHNiYnhM?=
 =?utf-8?B?eGZtZmhQVFFxMFAyQlRpMVVuNDZxOEhUNmJaU2hIMnFjWUtpRXFCUkZ6bW1x?=
 =?utf-8?B?VDN1akE0YzI4QnNrODFvT2JKNVRVYzgxanJ5cDRtVVAwM1lQRUZKeEo4VjBO?=
 =?utf-8?B?SUVTMHhhcmMvSWFWaUJaejRwaHRPdmt5TUVISTJJVHV4QWZSb28wMVRaSWRJ?=
 =?utf-8?B?NHEzZEJzV1VxcE9OOTBnUDR4RzFZaHVwa3FaQlV0bXdGNE9OWTlVZFY2NWc4?=
 =?utf-8?B?UDMxSHJ2ekw1KytaKzhCektmc0RvVnRSZHZwMDd2L25MdU4wRW5XRFp0aXho?=
 =?utf-8?B?Tmo4TG5vUWlCYlozNnR3T1A2NmovU2hhNHJBYkdxWTBiYkpRKzZkTG1qRkw1?=
 =?utf-8?B?K3dqcE1KblhSRllqR2c3WUVTMVZMMXQ4Vm5CVkVucmtCcWlCaHZCaDBMMndp?=
 =?utf-8?B?WGtMcjhPbko4cWZWYm5kWkZ1TEluK3JNcCtBN204cXhseGU5TVJsWE5aR0cr?=
 =?utf-8?B?aHBLRkhCamtabExYSjQrOFlzVXpodVo2TVkxNnZIcXlKS1p5Q01jRm9lODNI?=
 =?utf-8?B?RFcwUnQ0cWJyc2w3YmdpbnRBb0RwZml5OUU2Qi9XMXk0bERkdkRkaUJ1SENO?=
 =?utf-8?B?TlVHSXg5WFZoOVhxY1RiRHdqQ2EwNGpOMnk5V3dpUlA2YytaTFZGN3lGMzM0?=
 =?utf-8?B?TXRQWVNjTGhaNC9rVzRRSE9QNjZ4aUFQZHlXc0RYRDkvbFYrNi91ek1YZ3cv?=
 =?utf-8?B?Lzh6dGYyZW82a1hGNUkwUUN4ckhLUjh4Vjl0WXFFRnRURFR6S3VVYUpiR2J3?=
 =?utf-8?B?M1p1VjZ1ZnAvUVora2t2WUR1anluSFBhQjQ4NU1ZL1E4eklYN2xQN2ZvNlVY?=
 =?utf-8?B?bDcrY3FmN1ovUkJWbnNZTFdYS0cya0s0UUJDWE5IVUFBaCtkbVJ2MkU0ZU95?=
 =?utf-8?B?REZZTzNlYkF3TFArOEVXR25Pc1l4aW8yT2NQL0FCNXdObHVLMW85RHBlTWJh?=
 =?utf-8?B?OGQ0dHBaOXJRRmhqWlNpSFY2ei80SWx0ZWtGdlhhV1NZMlNJaU5GVTlKYjBj?=
 =?utf-8?B?UllMS1RNOU1YRWFGWkdTbGp1bk91Tm53WWVzTTRGdVQ4Rnk2YlVVTDNnQXJG?=
 =?utf-8?B?TFZxR3RiTXIxZXhjTHp3TStIbHlyVjF6NTN5RmFZQzROallQM0FGZ3pERUUv?=
 =?utf-8?B?VUNWMi91RUo5eVNKT3V3RWhjbUN5c01YYmFQRDRIZk9yWXF4UmpzalcvTU9z?=
 =?utf-8?B?TmRzYVdxNUdaMyt0a2pkZ3JGSjRKTndoL2NBRmtOOGQzS3dSR3R1aFQwek5V?=
 =?utf-8?Q?JsZet3MohuI4d?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BFD99E426937BB4EA7BC1EDFF137682D@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 20174db8-305d-4338-d51d-08df65adf86a
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:16:38.1216
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZP194MB579803

SGkgS2Vpc3VrZSwNCg0KT24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgMDk6MTc6NDlBTSArMDAwMCwg
S2Vpc3VrZSBUc3VrdWRhIHdyb3RlOg0KPiBPbmUgc21hbGwgZGV0YWlsOiB0aGUgc3RyZWFtaW5n
IGhlYWRlciBhdHRyaWJ1dGVzIHVzZSBVVkNfQVRUUl9STygpLCBzbw0KPiB0aGV5IGFyZSBub3Qg
YWZmZWN0ZWQgYnkgdGhpcyBjaGFuZ2UuDQoNCllvdSBhcmUgcmlnaHQsIHRoZSBjaGFuZ2Vsb2cg
aXMgd3JvbmcgdGhlcmUuIEkgd2lsbCBmaXggaXQgaW4gdjIgYW5kIGFkZA0KeW91ciB0YWdzLiBU
aGUgY29kZSB3aWxsIG5vdCBjaGFuZ2UuDQoNClRoYW5rIHlvdSBmb3IgdGVzdGluZyBpdCBvbiBo
YXJkd2FyZS4NCg0KQW4gQUkgYXNzaXN0YW50IChDbGF1ZGUpIGhlbHBlZCB3aXRoIHRoaXMgbWFp
bC4NCg0KSmFtZXMNCg==
