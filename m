Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737924;
	b=okuDe0mILkRU+xwFnCPAhZpuSmDUlpskDm7tqWH7R098Uzmngp3TfUEmK3z38s3tTHf4
	 XGUpkBMVyoskwoDBxlAus9SHZEO9qn+C3ZEK1BfEHxoTGJ4V9SbgQkutB7NyLh45nBlnn
	 pOY74j8Bkqz2p+TotEIzbcI5s0O5ZZIr2sXa1NzbtIvjG58CvLYqtPJMD2KtLAmmLciWo
	 uqFjdCPQ2SoVhL5L1EngxkmhFnSU34senoC0ePI++K5Xe8ybpPf9+Ggk9Eny+K3MRDOsH
	 MD5TLPtHyEvWorA3bnEhUHSeII2SUZfRUyGiBg1qEZ+ZkMI2qv07cha8HzfykWwAnyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737924;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=EIaUh8WqvE0RxjxIFDx8HRQ5CxbFFFtNTae9aOZxGoI=;
	b=5KieXNsbXChUqiHUjJpKCZFqHu2GAnqW0wSJ+eHvN6uI4P4aLZ14/2o3QedEVClM2BZR
	 fzZrhTCkvX8P4UiNIyr/RfTwpIgBr1EQoaNVsOQ9eV4+gEVrXwoei2FpU33M26MJExWc6
	 Ch3gAK63sTMw4N24zqCkIHCbJslQmmVxcBPdelsyHjAHll5Sgp5w16oNdKNxfz/2eUh1I
	 FXf0uMKyrVnFs1J+I181AGob8PMWdFKmK2blf9dvD/zu/Qq658mAbPwbtr0yTReqzl1s6
	 nmbW68EWEs5HZvsRtU+mShvQH3B0tr3MndYmVTzvBNXWPMhnYfICU5UNcrIwJN/3QqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=OWKDPOOL;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16636606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 17:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16636606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=OWKDPOOL
DKIM2-Signature:  i=1; m=1; t=1798737920;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:pjm3EVVsv8uvErhcOw7j9xlveUvH
   P5BtPYvX4g0S/RFShSeRn0CMxaXQMhpmBEMSOoOC1tWTzglwb72MSlh5iaAKb2Q2EcA5PTDOpCX
   ZzEgW5HCleZjEOajIB8+SvoZC0f7mGa+S7VXUK39gBemCNIIbxdbAWpwLC8ix/P0W/T//kX4tDv
   3rD9DLa4B+yTHyAsLklN9InI3y/0uGigRGObYVTf4VLB7fGeyJdbRhtaTWtmcjf3bRyAEFRhghB
   1fz1M38FSWUzRG+vPMJiHzo0dr8Go8o+o4JNGiWO3FNThsrxHJhObMsGOnTBtFDqjvFbE7wsPtT
   eOeWXVvugniYVA==;
Message-Instance:  m=1;
 h=sha256:
   psPWiJqsxzx7bMTPf1xThT1HqocrsaeM+uWDgcWq9gs=:
   2i2zCbCv4f/784lM0Ns4jtOum0dBioiTRrZb87WqJ14=,
  sha512:
   IdZqlciXOWTmb7pMnT8ko1xQzAcv+icP8egy9OcuFp0RUXOcl2DRNJTydRi9eWmFQBmNxJearw15gunuujsdzA==:
   Q+Nj6z48FAkYyQCmhQoTiz5bBrqGQbD3L1wC8x83VD6yjR1hueZ4gUv0iCodU8Ub7+73WyF+/NLS4T3N3DE24Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798737897; x=1799342697; i=aloebbert@gmx.de;
	bh=EIaUh8WqvE0RxjxIFDx8HRQ5CxbFFFtNTae9aOZxGoI=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=OWKDPOOLABa3K9Aw84r5dHkMc54naqWNoSTI4kS7I4FEXtp0qE2X0aUkI0CWwPQh
	 tvmT5EfMhYkp2IC771BRnaekXoeer/HkuPqMpAlh8RADBI8/KwPGB5NntgiV6xxjU
	 DP2VvDWNPAfDzoHO++afKsYeBYlEYhqd8iwzlWfFwRm/r3vFJP1PZoFC1cR/D6dbr
	 HfIEmLIsbu+JSDK2tefE529jVNxWyrsrQx9VsdnQFw8XQitLb50PvSOc28cTrceYy
	 u99hA7Tc2R18pt7O7CqBWZL+vHBbx9/NhicBpx8X43F6pqWzXZtNi/ZmXoYXwiRcY
	 WZA7dewXMujyPzEr9A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MOzSu-1xxgxB18Y8-00MFco; Thu, 31
 Dec 2026 18:24:57 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Yd =?UTF-8?B?VHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
Cc: Mika Westerberg <westeri@kernel.org>,
 Chloe =?UTF-8?B?Q2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
 Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
Subject: RE: thunderbolt: ASM4242 host DP IN not re-added after S3 resume,
 DP tunnel never re-established
Date: Thu, 31 Dec 2026 18:17:01 +0100
Message-ID: <--arYrXNRlmD9_9utNK6EA@gmx.de>
In-Reply-To: <bgf09VeKRhW39pHtrj41rA@gmx.de>
References:
 <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <34bebbdfbf2844b8bcefd302755d8521@asmedia.com.tw>
 <bgf09VeKRhW39pHtrj41rA@gmx.de>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Provags-ID: V03:K1:3rkRL0tXdaB5PzIeKE+/dkHcoqShAM8fVb8yUrySCpxYJYGgMS6
 +/s5V/Z0XJ6rxuhHYlXXjLQcPOYZuvBJYaWBJBwY6rYeF0BbHIbmLB6XZcL9LDxeYabUaBq
 lr5PqIqWJ0iti5a8e4qNPVrEPuelNN2NTzqPa7ELrlEyFKjSAst+WavfJKRITovRq+txHuI
 3l9Qr1WH36x829+9+YtjQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:7ThSgdi+kZI=;AF2k5QDUND3CxDMyH/SR52kOaGI
 ytBsSYGfKGuPVDW2SxXcIgIokSeJ5bMJ23d+F1FcPuf2wLJBvwXVgNd9lCYZdIxIhOMpTtNo2
 VmITXRf6dquvMZXLPdpzzx0gr/XUUhoepiY8+uISpGFVbcbQFf//WHKHGYcmmfD0nd25RVk3s
 n3jAa7uui4eKbUIe/FdIPqZwCIgUNbDHyVdZddU/W4XRCncygEfd1IKykx7+Rne1e0ua6hjKX
 G24j6WvxTlLe5iODOmK0AF1jgdNV/u18hM5cDL9hAri6G4/XZrUiQPM48YLeudrgHaYZpary5
 C/CZcr8JDky76/FM3dHOBsPmXYGgUdNAnKb2rlDbreuYyUKe3axzEKS/s+NPBVTmWuM3sZrNd
 bRNVXxcinK5OttoIrdoYlkVW0yKRc8+DP8DovuYVIXS3EKFBUKuO0jtGodWuz7l4kC4oGYhi3
 cnZKEyo/q/zwzMafkhAeubURnlHYgnHzZWldbO06fplqHeuDTqRjj/j6x7cZIINwVkM/XuyOF
 yTT7+KkbgM7LRVNL2/w4t19rJj62oK8fOmW8J7HFad7GNIV399c8ZXMZEW6BPNHZStHSi2qx8
 1mEbuPAX4sCM5TLn6BmkO7j3chbXkmiUIoQAPZNkFjZcc1tg2Hb3/xvbFG9V40NzbEqSEQLcp
 JNYMULjrhH+Z4wUYCU1RYT632sHcQRymN2HlFbmoOJADqoYzDxfiZM2uYV9O+TgBLFPXW635p
 /lOcwvrpaO/izQXFgJn2y+Mzgn+U7niImAuFiKHpYdbqDpl5OtcfQSsXIuKGqYO2S0k5UQe0j
 E9caWA4PFcNxrdqVv0PkmsO+PgwavwqHJZ3Z49OucgtdPdUbtr5x8ne1Igx9omJoq1pjbmP/1
 I2sXJJacPpRyYRdIbi5izBn8GFcWN1/3Bn7GBdS2cKLEuYtLpL2IL9AtJqHdpymg/0Pa91NpZ
 wAATG7CxlZR3mX1pylHOw1xT4d6THE5eF4F6C/rPCeymkfzwJR86yl+IYocpXRBQGz/C21aa5
 pj0vDW/38FGLV7KTRNoVQd43p8/RekBKl9zG7ENm1At+AmVH95OD2IWIgH+VFXQ17XCtH/x9L
 RQoPvy2oa+9dp6zqO6PtH5bhHDOUNKAaZTmMETvBmteRZCqci2ETxVcYzYi3G6HGbKLJfjVjp
 7nEGdlT6jlRw5CrVhNWjgbSBq6eV/XYro//IGX0RXFWYRdx3+GXpEv4f+HQ6dTi6yykuUAa0K
 xZgmBnPCgMjPraAX+KRKS81SPpOK4dIpZ0TmiNaFT4QbJxLDNErEyUndMcreFa3HAAtc2BWzn
 kgOr23LlB+q63+rjKd/YXtEVJUNuL5YMDu5B2sgBEpSbtIriFjncJY9ZgRwsMQZT0DTGOhaBf
 xS67l1EytmHM7XTtPbm/UgrWSOMT66tvpmBDe18F7U5SSy9vB+g7PpvLEX+Baemqeal5ua6er
 pcaQffvGrtzfQnsJsSZPNHTVCYOZLQvs0Jfx7tkKHXZdZ4ozHPABii0mt51oM/Xz/YqprKJlp
 CTJDLRs35d1Ynns8sfUd8I2rbMqsiBrZBlr/f+CHRxqFOzfMg1cyjaKKjFfaD9zouxsSZIFaM
 JjfixPyEq4tMWSogiHzLDyf2EIYiU9lNTPDalK78oLLS3lzJqwplmmawOxHYGBbg34VzJMbSq
 Uva5g/zAJZQ04X9OTEaYU0MJEtFHJTr862EXQBdMUNxJ1F+hnMaJ7pROQUdwbWZcX5WUQRc0J
 P2ilEgT7cAgERPEYnNXXrUbFypZ6crjQFIpYpYPtrQwxbfifIgCCpGM0/6ubJ2jSnuYESD3O4
 csPfuryVIcVpVvhHnhSSDHp0kkSUIxJ/mpvSmRo+XNFsG6FK+qtBKjNNwCujpL+hmworv5NKX
 bgM4KLeTqKpfU6FjgweuSfwGJaXbCBgn8RMvL0/4lwOexqnpQ9ie3iXSYDaBt6llYkxGEc2dK
 aKuwV4JjAcUSGaj1YI0QPiIsL2bXopeneS4rTfY0wXN2ikwKlwzrC//dA/wQB2jInfYfTsWkJ
 2i0xHnMvc6V7wbP3IKDsZEUxmTM2DXCek43hnvQpfZbwsGAouzfPxgmNpuy9OHyTe1oBGRi5S
 gEpIOZkdTXprsVRzrXquI6/jXid99VcSYehdcnuXYZHFsur9mGn3HrjlOoDkiDs9Gq8SesOqF
 fi8XIUUQ/tTZJeuGxYbKPiLxGPaa8w/kmm9zrc+mEy+TGzwQuKKo6x8GN3PisO/RFhqi8ujMm
 bUkGzByZpaqF5IcctQOpuhApZDmFbCL4wt6JQfRlzNvAgWLqwXNZ+HQ3RyaO+Vw6UD3gMRvXJ
 yekhOPux2wnuJyiD0MPwtq82HpqiAnWbNtU/O/nISyA5GAJ5sVGcyHfg4FtdwQWPe0w8NmQZr
 81OrgWIgHbPF8X7Mvt4xgSdCNfMlY0bW2cELGoEpeG1QFFUqqh5bcte2wrC7jG64IcmRltzOe
 lD0OXdwekBUbXMFgZx7UxtmIUcKn9Pu48bfyjiE3Pyg3cQp5tuMmuEQzydggf0RGwNwLUq2yL
 vgPMo1g1oX70jhLll8USoaSWOOVb8a8dBqaG4oHIhnqmEHv9aglSBKs5aPbnDYhQUwaYMmrEF
 TMlYyY/rxeXquV7qeirOxY2OnCXKcFBo7/Nm3v84u1Mvk2yU7zYgn3eYmN6cw1nH/qmwcyQOL
 tMQx/R5YemuRv0cmHssRB0P7m00AEnwYjCIFLu6dBgiPx8X0wvytS0jEQslx5f8Ll9LZKhepn
 Jwc1fVV/EvdgLfpeiEhsV1z/pMgS/ackFkARfwqWDvKYeMqYIQrh+9u7kCKP1LNUR3FCubBW1
 jDkoh4wbF6m3sZOp6opZF80xay4v6iLHnR4bsO6YrbnsRSzfqnXmHrKzSS6wfyCM84XGnQENx
 OAFOK37NgdjENuR489Z7xaroYZgo0Su4pReZgtobCZ6A/wH5JWES+XUhi8yEf16TklGhAQwM4
 EO1+1jGJcG3HJFnMN0vr95oS1/vWQ3VNFRDbONap8ipQmeRYkvcPo/eYKkNLM9YzZ4facbxi3
 8I79b9K+ajgcwwONeEBthw2p5TC3B5jsdG4HTZtqpHq3PdfE1kwc8ZeYshwAq3RUhTA8I+wGv
 l+gt2EtHP+XQq0nDr/GotTm6v+CQreDL7UXGE4n0ROYigmY9vHhvP7bcJUJ1xBxBKfN29gjAn
 y/7wtDgVm1EJiiqDln1c5vuQawNS6ZM78QfbkL3G9zyWq7I5e5NqkLxqtVSsqemuJPar+j5/8
 ZMZJMQIX48ZRLsd1UDf4MtgGI9it2izB2HksvKPN5sC+4TnAx892W+xeKRgSQGx4/7qVSAQgl
 91Om6rkQ9Cs+tFwBMiRtvht+z1T3raXTHVmmZqWLNHI5nrnOPZYZ1wGwCCMNoz0ar8GO2SfVB
 IjCa5uUL3jEb1ZJ+AiJzuNSZACYdnTZ5waASZ/HGWXdkKiNyciRslvCkYqGvz8suCaDp5sabe
 6WT+N9rYx/UKSnxWQYWTS19HZmCS9gGeKD7fd5m4Ju31US3Ijnj340Epsilh5jMNbPyYA2LuY
 23jqSTL25AAIq7IbbBa4i1ELQOar2c+Mv6jyQTzBQ43Y8oiDQCp73pmR0tcjmRJnSe/guJHYg
 uH5G4r5pRX+UuNPwfPdVho+8xvMpsnQEJE4X+42rN5kTrSL/GI/KctNqpI5AnMly0itMz3Zuo
 3hnO8/YH6LrLWXQYQFDigpKYC73FvJ2P2mhv/S6Ly21VicrQXcXGfdasQzSdcSF39X6r6EWdF
 gy7hJPCH5GGjXE/ToiTK8NxYdCdEW8S6OL2W3SiIrPYPvATx5Gdgwky0Y78S4WdTwzh+z1rdm
 oTQBbPaBfFxtV5MuQHGM/AFvUVnDxP9yXPMMpoSlNA8ghG5ZIBCRKZPhy3I12q7RCaGuj+OWL
 K6sq5MYenU0KztjRxVzkCT2qPMOFuNHz78ReOwIVlFJiI/BsZ4M6mc3Q95H6iuujZZsG0wIZH
 HiKxivqzOvpwV9cKy4t59vfb56Nb58oVXmI7ghs1LMlicW/iavM2F4812BbQgRShursgdFv8Q
 IHVZF8gpcIujcoruExJUs0EBkyoipdwDQNpf2SwUXKC+dNPs3p020sWqoM5ZPEIrMnF/4egGT
 tT5cK+RRP6ofKHMZ0CVppavT4dhFuPXFEv3wbNUGvudeqImAomqQMor5m7wfNKZUEs4+YIuQY
 L43RdPy4TPjm1bdYLQOhHOFF1sM6dwmr1WAowB0U767aN5fEK6HM0jKkrt/QY1T/qENMx31zv
 aDXQhqZn0jDdX2hReJkHK9CpLMKLo9Gf5V0L8Q/pg4PwPMc5lOqUay5P6gtjeSf7f39Og51ub
 jzWp8BmC7DCo2YiXb+qiEs3QHLKtv1KmxshBFG7waupsjjp+ztKc3s+71J1hFDSMfgRnDYV0p
 FhdCnpxYb79QM8jb/wMHuQAYHAzFs7z8o5i5WR+1pNWMVRktO39MEJGpUILan9KUO46/ajx7+
 FSto9P+e6aHgUIqvRYdJd+Pu4w4mhX98uaYnmD0S5YI9ci2PBdwX0FqWyycIW0PviSL3FmFeO
 HdZ8jeS3O9ey8iXqZJHOzEeiKRZGD2M5unem3OABnIw76fuHWkOE1E3OF8HZOTVGCfrr7abQx
 WyE+Q8rgiCDFaKKOiYvlwq6G7iOZv3hZFjGrauQ/AxslrO2YKWg0GcUD9RJJ8x0OTglYjz7n1
 te3xFKkr9q3uPsh9pRGLFxbK2YdKcL7vZWLF+KRMT/DP/dJ3gd+upLMKq8eKwlD2eGkL53r1r
 9LwojRF3f3ZPrbIGgl7bz4sUvWVi/BGfsXzDQ+1yX2X4mmzUefa5WPQMp2wz8SzK6P+W3+J+D
 RE4DTlxPq3jF4k5ULmfJ0ewVinSXpflYPs6dZ4WmRNwLQM3GjmmYdhobXEtWxp5FjFkQvne92
 XOeg8LrRVb7w6NgonSRwV8dDPC7rs+prLoUr06WtIj1ytb8TzPEaVexiiEZpOe+F8OJmwEd/R
 NOSbiRMrr1qcZXWdg/w0ta6Nt79/l63pHDvJXHVzuJOdFZp52y4yS7/Tkbvy97ldWuDnssEgt
 CiCaCOyldgZt6UVmSSwsXDoVmr4HQyRqXnK4rRpdClXL+cp+HgVMtBkB8kL/j/ESrjiBOEz5u
 7kN2zOWkq8+/R8cZ6u+yEC3d6RMcTlj0zp4cG4q/VB+I0Q17vbn73YLBKdPRAcsC89ilgtrhJ
 WHnv3BL8JyAqVhQ+OI4Mz9SE6z4i8tRlxOirZ9XekCyztrsE+Wac1Hin26N02/mRhqkJ+f0ky
 lKhSAXLTsHNz1s6sQYWsShJlO5OOaABd4QgAqLfQJxFpYtZIxNkhJ21tjRGYVIkHGuBpxzl+8
 r9HcHaWcKm+fKbAJwBRF/Q7Gkn28FiyOGXUc72qhkK4WZ/+wOOGCdlxEZxmkYQihWOtgR9TJt
 NX2rZVYm1regnH604++G1fiTAc5jLTcyA9ImJqlyOP1dW0h4F7U+a36mTwAjWzavP9zLARWHd
 +A+t0BSv1QPyRpV+EQPqhL7dYj0xYTtXwjLirTXhyp2YGAUDq8euJKzi7h7qFmdC/hdT3GriL
 enG8q5xBpq0bEzMYsTS/TSqjVcvqcmQWMENsj9GXixtltZto+7kaqNdzWWA6zp6ZR4Tbz45ga
 dfpfuCqmzQrHvBw7ssfv9m8F6xvi2y0drO36vnd1uc+LbT1bU8/dgtE984oK2ELq+IGlSOc4I
 okw7FxYc+aQsJp299iM9MtTC7ETzLwOcn3coSq6sGNPnbt3tTlOrnLTy+Og686JgmbwzupyJ6
 vqNHnSoqO+k0qX5OeOCQo6QR9HO41Ysj1FW5u59eVaAWfUR9vZZmfuMFb9uU6rjJFfjU7BEGR
 u8kDKthIqWj5/kOCR2T62js+WPsZ0rpkH7PS4GRaGQrvMrM+NXDMUGv4+J1j6xxh53MGI3uNg
 Wlx6AIepusLYwPQqU5ktZUHj3O4Ko7h569XgEDs61/X6lFutRrqA7+mJreAniyMOxmm6jpK1F
 EovRI3agyEhdcU/1HCoMvjTAkjGfdVlPwttVNLgc9SXQghXa9ae94B3TEVpwgTJLGZeRys0bF
 fHHHuVg26BrhjJ8TUyS4O2lM5LNkPrEdhn2GidkTFJAsETX4d3Me3DzrRFJcy8kIWpz6ZDXId
 vVWn5YbeSWJww4F5jeF7dLE6pzVFG+jMW9pwhAyyciEVk4vYRgWqxd+qkR9GeBt6qRuyqCPPZ
 WsQSP3y+BTWL9vmyHYNi0ADG+VBEWMJvDWZ+LGASSz+97LHLC/6pPadUs5V1mzpXEzdV5u14G
 LGY7qYHaoXcWkOvn2PWW3j+d6odgA9SeAuMrwaa+AHzOQ2wzVZIvoShtd65Yt9Po5hGigFmus
 wGlPzd/Fk0OcWUZpuyn687oSGCoZ/TA39RQq2/C91LrrTPdHNfa/zeJwyqlnjLiQQRHZ75BoD
 xdYutmStHhr7We82k0qLa5ioBsqb3tVmudHdVaJMediTBTzimh5Cu4EmwFfaBpbUrD/ESPwLq
 9qwN9KTX9UxsEvxae9c8EU7gvMiY1DtnpsdqCyai1IxAFFIG5v6qTWoIz+V9ECHl8ZrBpfjM0
 9mCaBVT7NoEW8NSS+V8kmm79P1NMm6O8Fksep8uJfm+eqd/wpa0bY+i3oJt6V9XCq99aE37yJ
 cpFUeystu5ObJQEcYa0VFqO6rTX4Rys1hC6dsnJLJP/B0MAgr78xWyXAqyJoizuzvmyEhvuJc
 EqJolqCjPkF8bs4yHOWIRszHkBijH0nUAKxOPwdrx0qjlF3uo51oA0J87lwIfJ7q3W87L7Wxl
 t5960/m2EOdQ/lHODGB8F5VECDLaWrzmDPqTKZ4enQGRQ47CLZH8cU9pWx/WfMt1REjeXA9EC
 vJ2RnKuKtf/8Jg7f+SZgs+122WRLCUgiPJ0z2iE1q0cMr8HMPUQ779DBQ+DCKSb9RzE+NIYhx
 2EWfCHux19DEiz6Al3hcj7PMnERjLSrkpEkZLo7y+fIm0F+v4KSAXzfWDXL2/K0NPOy9XrZeP
 GbkC0Ok8HQALJGVArBFBNYMjfuZdbFXTmCXPv8FmU25MlXzcKj84P3fkBmaCQVRWz+NIVm/Iq
 CX+2PghhKZgsBihvih+WaEhlDT5pdbRfyv6s+8ntjz6ELZSxZiJp3Kx00i2BFwVmCOOQB0w0+
 gwcibgJhvDk7ojsXtuVKa4ofg2bMi0dbbwsAvGa5jEpVtKw9KoRRMeLgtIJsa4RA==

Hi,

On Friday, 18 December 2026 09:30:17 CET Achim L=C3=B6bbert wrote:
> Hi YD,
>=20
> On Friday, 18 December 2026 03:58:33 CET Yd Tseng(=E6=9B=BE=E8=A3=95=E9=
=81=94) wrote:
> > Hi Achim,
> >=20
> > We have notified Gigabyte regarding this issue.
> >=20
> > Thank you,
> > YD
>=20
> That will certainly help Ticket ID: 2101763-1.
>=20
> Many thanks,
> Achim

After receiving an ASM4242 efi shell based firmware update from GigaByte=20
eSupport ("The latest firmware version we have is 251223")  I can confirm t=
hat=20
the issue is fixed and my monitor wakes up after suspend/resume within ~6=20
seconds reliably.

Many thanks,
Achim


