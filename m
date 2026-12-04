Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375982;
	b=MneNiiWx2molIi18nSrqDswOGTdW32DB+Nu3OGVC2V+OA6mnrt9s5smu6sG1X94GwOMP
	 xyaCLISBd5Bq7Rwbo7Fr0Q9W6uvnHismbHXPWMjiug2eBahgGK0/k19oVzBGn130BaLv5
	 GY76A/c6uXUiKPNqi/cCN/nC5qloQ9kna6xYTGRT9io5H2P50E4iF9RLBBNWGMrxF5cSi
	 hR9noAcoVthhB5fU75eG5IjebCrBoKkjyVpztimzCDMxGmqbe123U9eqPJ3T/h5DiyteQ
	 gccf6jYxgqMTX/fScEHuvh9JYF/oDPS8THD8UNbu9jwalteppS3UxiJuLRaHHG4TztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375982;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=Xx102ygU/18rPWsGHdwa8b50Wf8anA1X8BEzYVwvbWE=;
	b=v2y0qHbH2RqTfQXP/NR567eqcVQEMuAhstyszzQn+zn3bOQpntnclNmL1/Uc+GSKk95a
	 rrGPzuW2/nyi7ASmneQBOXybT3TAtDpmyPg513R1CvBUa6JDFKv5f5LhIK490rVRsqPUK
	 Et7cpRb9eVHkokDFHx7plvQPJU4GFy8ctMfRwN4q075K9lbUamAE/+PGR1S9+P6Ehcn59
	 3IPsWhEt1Zv2dKhACtyUvgRpoKbWMQvZ1KmxzTZyix1UUJiRt+u/6fyWOtxR6wbZdhxqU
	 uxPIEvCMzYTTA4lkRMI5cyqBr86Jub33S6OU4Gpz8K9z8i8WduaJym1aSH90ICdsj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=a0D2O7G5;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194A5606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 09:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=a0D2O7G5
DKIM2-Signature:  i=1; m=1; t=1796375975;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:nMn6j0gGcZuAbPN1OjWDrSeeexTb
   e5OVOFESrfGKdXCKpAyLJtjxpDmzXiuA8AXy4J3uMyX3KH9LWZ5ceSOAaFd6A6Iog6ZyLo+yE+t
   Encr6/p58wmu9N3/PXifWJsbeKjMTDjDld4j/BH0/NPCHsgd2G0nIl3cZvRtXnk/RuM8vL690k+
   /uXDhZf9ea+RaxyLVOlgIC7NlO9l08CCmYBj9EVEES6XnCrGEg4+Up3YkXbvV9BtuJk6OklmSzl
   p3vK+I1qbJw5OJhgZbTNV6Qyg7Ko/PsH+D/Zpnewe8w8yWXPY0ORQCiHjEOwHRAFQV0ePt/Jh8p
   epSe/WhV8dIaVw==;
Message-Instance:  m=1;
 h=sha256:
   hM5qrKqOvz6bHq0HIhyhthAO2lAWLd0R0pXcaKPDqaY=:
   EHUk1Aq7DWTQSP8o/A5j5qFHDBWjhjfgZBnxitbelEg=,
  sha512:
   99Y2CXLo1cUiAsYyxjIPESxFnv7fuwIlhZeMEVBxnVOahHtMK2jljtWw6ewBw/wv8xHdUk6+cYnMSFFbPrIudA==:
   Kp/1ujRB8xRtGB+dVSa5UcbB0R4GpitrAl5m6xrK2zEpfP8WrHS6mxK4H5cyGzmNGsQY/gpMCFY+ESRuCjxl2w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796375959; x=1796980759; i=aloebbert@gmx.de;
	bh=Xx102ygU/18rPWsGHdwa8b50Wf8anA1X8BEzYVwvbWE=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=a0D2O7G5/b8mrSMeTgedc8qhKvTq8/D0MF4cLeNV22JF6BCI918CMUJg/7V+8blO
	 QeDD6NvI9op5UA0ikJkdwPbrByXkdhSQn59m90wjy4ahS4ZBHw0s73xK/sYpx5KwS
	 a5penlm2dFWPVNy+kCDrXpyNBnA7kiY4vNF5+okpfYJniTPhKP/AnT3HONRqvllLS
	 NycD1/C+QbOi3Qmkvxtzk4euSbWDRh9WgOrdcDINYz6XkzqHUvcLBcQ5gyPqlq0n1
	 iyN7Su6sVL51nWhYfrdCEGMMD/8m/XkW2sWMFZhFZzg3ycZYtzSmSU6sWd9Ezv8qx
	 2xWT3JMRnEkc5KSTlA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Msq24-1ySLU63OES-00xent; Fri, 04
 Dec 2026 10:19:19 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mario Limonciello <superm1@kernel.org>, linux-usb@vger.kernel.org
Subject:
 Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel after
 resume on Ryzen 8700G (7.4-rc4)
Date: Fri, 04 Dec 2026 10:19:17 +0100
Message-ID: <UY2LbMEjT0W71pDNwH4RzQ@gmx.de>
In-Reply-To: <20261204055505.GC953667@black.igk.intel.com>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <8HBCiDgeTTSZCak1oDncfQ@gmx.de>
 <20261204055505.GC953667@black.igk.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPart5nLgcHdvQ8OxIoaNmrSu3A"
Content-Transfer-Encoding: 7Bit
X-Provags-ID: V03:K1:dG/W3VGDv6SzD+6fzSLKWZMjrsKygYPcD3qp3CKQ9ExpMHHujXm
 uoeWLhJPMvcDP5ebJAEf17ebORCyfrebZrzmwiSykBYtT3/6p9jP4Eg8nNv7ZCXWpxm51qJ
 /EUk1W4PPkkraPdrh5+DREn7JEhIp/9/eg2bscJW4qHtzLXdpYlu6XplKeayDRwHU+PNG+F
 5H76NfGgny2hLCLerr0FQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:5d22o0pid9Y=;tgyrtPFn1z+3CU0lsDU1K5a2RfM
 Asm7GClB9Z+Zr1uoK2BqJZ8Os6AlCN1p5T+xeIjPZjvXT+dhF7fgCDLRS64c9s6+8huzTJjIS
 bin+qOYa7uMsep4rCMxMMfSUZGfaFaltzbHbmY6L/Kg6K312vzqm/GjudmmvryxgiTZIxhkdu
 OjArTzsf/B9kHLm+Eh8lWzFMaqHNluFnT8iswA+JK2LHQTvc3FivWYUObGjGGQKd/MMik3DIA
 08yB8e/c78eRrujFVp3Y5Rl6cKe/lkUNXzZPY8+8apRk6NJgq06YBbjNJfPiDfdKoOkr8jXUZ
 uv0cZcQMUDWwIdxBfYUgaw1H+qSkEgf7aOZS/9CIo205xw+PvYu9arOzH6UxzyEg8TryBQy/6
 rxy5X4bbXRR+2DZCLuMUKVhUMldjB8pN8gAvxNUHZbfmsJfM1tnrW7eWfY1m/Qs80/n/RjKMP
 D7jkthV62GffPCV5eTDKuHvpSRkx66fzYAiDOqsmOL13zl1SzDFFcsr1/D2bRiFIv4HxcpC2J
 SGeS4JWPPSEzdyuoW4wL7e9CJ2DzXTf5jqL9PuWc7YwXu+XCzPPCqivC8TL6waagEDRwuYbVL
 fUWYDsnZjZQDiqdNrffzCHargwXRKrnsEilzhjRkGBTGrApEsvILVDpPaLr4LvJAz5ep2/inY
 MI5BOELwWLMYk5hkO0LVPtddha+m5brFTpQ+IDFxz/+LfgnRno/yngOiOVPEVMBTIRA0fijuE
 5w7nEw8X6JWwlr9qnDIFMtnn+NTCOMkZSvtH0Q00G10NvKgTXRrUrYCDQzrRoT8/hd5X/Jjdm
 HhNxsB8of/+mCUwkTzkEV2xlaaWxGflkRsLdY4nUJZ+LN0kqpn2Duw0c0dhicsRR/RTSMBjiq
 80Ut38VKNCsXPfYlGG8EPZaftF1Ee7wwICB1NiN4D4BsDOdu2e7DZgVUroDSJ1i74CaWuB98C
 ++BD2ovRJK9NQoaRJNdMYLv0HJ0XdLe4fwRP8xuSWjiLWiX7ai386qGvP/UNiu86S0hHmMGsg
 PN8CLHzpfZdSCZ2BcoAcTsdY3f5CO6sF2Qlq5pYaxcorUPlLMep8QBM53gEAOp+k4wDJ+UhjK
 gItOPNLcs6mkrs+TFwFYx/29BAPTqIVbgd5GFZeKjH2Uc/W1s//NXt/Vwwz6GQ1tDM1xLbmjA
 7fmd1TBTpHZ88V5vllfsZPl5CU8ZgDr08Fv7RcGj/XM6+BVjbLseMF2tD1OfPQRJq49nlUALi
 W493KDjgXLPMZ6bARi8TAs778KmmCDajQTGSdi77qWbZIegSjJsRIdg4jfFb8d/VgmtSFMF3X
 ayngjtphr1wGfZ1jSxBNfTMY2DsKXacbJHQh1sxkpooNeIz4ZXVd8E2558Z6sevM5s625bDl7
 w9Oh7OCBNQW2SxniwW6HCbnKFM6sxwzPxpC/FtL30HLDm7nsdBLdjdFNy+rXTr4WTRGfnaFoJ
 9ME/t4+bSfQp1sP1nMHF6oeB8ftxe1U3rzAQnpHOsN1ta/9Mz7zcnrOdHvrkpMJYgYhDgzuz4
 viHNNI9KuHUtVHWi6a4OWCAtyCj72aPf63SFQgZiHEEB2qHVRLseGo6A8Djn+B578hvkVRaaD
 Q7Hto0K/bqCxxl33zwmekNtyuHwwH6oNW2NX+D1hvVkaqxL0J/rkeidIWi32QE3HlZrbIUFw8
 sH5Pg0Iypc2JLYvJoo7sGbBUf+L/RXPp3hQT1UvgebKa+j70vTQ+sOb3w/s5FfgPUA6ZCRYEl
 fCzrdWArwK0W8QJKMPIkntT9esk+ZpYoq6RI57aB87WYmbJbyfB2Huf3mAkgbYpkH1I2vUGPS
 +wYhxm6h9Ca8ZBzjidkjthTXRme1aLUaVaVtO893wVT5S3+CfQuIlTO4+gaZyd4ejAxiufklw
 SsuFMBh+uDcdch+6GqfApKGje3dIbBEwZRyxVG0WXXvmi8QxzACvz6A39sDL7SgwZUnO2Aw5c
 kXvGAM8aPJQUa5bGMOQ9qj78m3m+79hjt9k2W0z/Iyl7wmzRplfhMv6u0PcYOgskKnGX9nfGo
 /0EtkL+MxxZqDkvBpFCgRh94a3RX3aNT3NwL6iOVZqRz9bhpFpt+LNCUFWGVQ0N8kJUdBu9gH
 9b0VfbvvGhpjEgdqmz0M2iALvlAAMKUZIpVYmFxmyu1qNtK9CbPXuYquVWfPASWT6gxAW4BSU
 zZ4/wsY7+zCZ3ZLuTV39yDTXxhEmMHY96toCNrmhOFmrR/VhyEP/k1fmwDaLIqgc1gU3Lq1N1
 Ib0OYxa68B8Uyq/RWui22MPfgf+eumywHUxuyef4rgPg+IYxXVUM1YjXIbuEfis6r9+LrrK63
 SN2dTNH0ldYkxrIkwXwhXv64lVeDzS7e0QxR3pogI/JUTtlgEVLwJEbgZzWfdAP6qNrPaJm8h
 mn+OLxBCTTb+YrxJU9+mLnBAEN7LY06wsA9+7ptc2cxjJgDowrpIiG+4yNmrdIR8iOJksvvOC
 DvkZ1eH9x4wgGse6wQFfnwBTAbsbkQbcq1cIVYR7TO1OmYDLdCc86QnvtJfIe/i7H7LZRiGR0
 Xsepuo/9WvMNFP+qkAtLhg1xqyJxcq2ui/gwvzHh+I+zhx8ydvcdYNNgrjUs5IStentPR41vS
 E3znpy7lZcNgCieRxYk1dSxWVoN6Dfy//HKa2UjnWnOV5b6qe0FLVLFCjp8Mjav7dyoLznUJT
 3K2VFcJ+js0aWHsBV1+DWApstbney1ABv58M2QM967b5cyiDDhAFrwq5ut4QbcAv1qZ+Jmyr4
 PB/p7osdOtA/ptuVoF5KQKRP7fEiAI4DRyTjqBGSamsMzwiXsmS10YMOQtTjVj0weS7RMDKPo
 Zd7uMRAmU1gvQlluk2JSq+6tbpLYlIEpjLV5y3aslAE6HFd8vmfmqZgFUO2wlSYjnfPnDEtSK
 Hoj0zeUoBE3RcYfM2GKy5YV0Qu2zUYjG2eJR1YlPEp6xE/sME6GsqN2xxWLChOlL+lHVeO7wM
 35JHQ3L6+6BDK0sCXBD19Sy6t5rhEUkFuZA/9FNebzgX3leCerJ5bL+1A3UYhazlMEIi3O0h5
 Zh2u69j6o6CwO2uHuTtjZ4AdrzaVtIWqkfzvMQVUaDjcsFXw+T/Z4I82BGai49sAxxvk/kkJK
 KMA+CNAIWjWFLopTkvFtRvuIQzxd0CdkNT7RBxevOhzQyHgLOptuYZ6H949diCIYXfF1teca/
 aizIXL47S/OUz89LPDKO7G8Vh23XvmQaevRilCY7+6aZ4UYSNYJXDbHIU7w7TWdDWfiOLE2mj
 6SM+lhAJqOTrUhIXoQAI6xorrVIHI8IOto4pFGH+ilJ9jM4Jdzqjms4g7FstCYssdieAraI/Z
 rTcpQPL4VdMaXbWXvX9NTsaLQszFaju6EAdgThunKR5xzNZCMiNrpd5NkE6/o7USUAekPR7WX
 x8oRLCk1PEPNT0NJ+/CuOJdVfocEf8Sq1aQVrrMcqhQIhUK7yp+nrqmsYyzpG7pqibPT0j9od
 p7JfPE0edEcPrmwt8vBMDIHjCYfDZoxcXiFwCpX7iUrkiLdVjgGWRSTzTE0jlbUjLIAdKzQ1y
 1IJCMc9lsMyUjdhGPqjL68F+wGV83hfoVJUV7EB4P/Y5y3I9rMsru3dUfX8ZbSH0ufQ/SPJ6/
 KRxa/Zb1t7umJcC8rnzK0RNpq05Md/zLsvS9EyrrDM+Mve98JIJNVK39oCDMsYYPAUmfzoGAJ
 81KD9luQ1y2z/7MM8FleYQaAraEtmyposjZK1E/6J+L1XAThIln/pZVYerkcB2m4YxA8UgZBO
 cxzDQbU04eXrKiCuECbc7YufB3CjttA/wi4uO5tcQe0mUUKRo6BdDq5fvd+cxmoghx/XvLZl2
 vdUjgn5RXGqCkgpKj6LxMLThQxvYKzYre04kyRWcbgAiS1aTpq5xohPYyFpaoaBBoFb8HJ+oQ
 ZEYvu7PPeDExjdUfVW5fXJ2hymkdCHyLRir7p9KCI5wafQvGhEi7l7IwXMBgo4Yb1YED0z1r1
 GkYIszOtUYauTtQTpzluPqgq+lPFI1vwxQcoyk+8Sw2yvm5thh/r0ubbLR9aM1+MLm3n/H4NA
 35Nj4kgbk4CdHVTeCU7m75w6NOnuyylYvp8LCdyIcveYr6Cu6gFaWqfsAdhdHHtxOjqSOefcA
 YYCu6gd5rg3Otwk8RQ+xtmV9DtZuMMuxoXst/OthFQoY9vs2ii9X9jIvtz/JBlo8DVNh3+sbF
 LWTtnt/ANgzUsMgmf0fJw6KMXcmEOXwZ1nfWjyeW71oVOQ4DOqHEgj9iNC97zMs4lvjEVMs1A
 +NqbFLXUwyMtOq6kSr+FyvLiQ6IdDyOLWIvrlehQi4U4WlcT+hC39M4jglGwpj88eLKQKu4rp
 ulIRlW42+LRL9PFdpbUSLl9QIMJM4vYkJD7uafdM6JU8DE09BPIwAwlOJthC4+DdztpBTFbm+
 fqHJE5fJ/2GL/cD/82ereUqiMXbB5+6vLDI5cmq7RNVwzgW+zch0ZOIMOwm3qBwFdJVgJHTHu
 S+zasIJ8jTcC+Ki9bK+Ine3dVVxM118YDTXmFctXkz5DzVw1UoLV0dZpxSgUHxy+mulhj5Vo2
 0nAiMGKXxyqUahI4f/ap+0n0ByRoey6go76BYQuz8mCCszCk12HicdFqBuYYyVdME4vkmc4bJ
 Cg+eC1DTFscKOQr7MViRZOGBB74/os1IwstXcZOdlBe53oKhbv1VkNEAkyGoq8cofmVApxfTN
 ovtGdb7pPx9GsIZ4nZPwNRLauDb9iVvTKdoI168kIootVT/D3j13/7EuXVpWQjqiTWS0Z5gpk
 AoUZuVwSKoSgmQeZFmKCD1l5xWjD1ZewXohsec3CoCMx5bUfFicuZpmBtYjZNyM1MyNPPluNf
 0adTf9TzwEU+n1uS+YrbRVmKJGAuv5jTbSGdKdDk+uT4RmjXRV8ZT9GotsXxsoVRxg8ErYJ4e
 ZpE+IJd08OdWJRnEq74mhza4Cx21mzchC/YjxkWKo2YKz1RwDDXaWjWNxXSIaZkZvT7tAsYxb
 6vUCUKlsCORYQmiLBHyRU+ZUuklbFKiWPLCHKfsxJyIVGEq51m1pxGOjrR2eH9kO4kETSHrMm
 m5mvGxmeDNusGcFHgO622C1wguXwJ2KO6/kAFQRZMJgqIkiIFRpebjBmSG6Y7au35/mEtlUD3
 c2BdGhAKRhUsLosz065/FtKrIAHuyQXpD5dlExwRRj/bCD4krKkeyKHResj6rEeeS1OF0+4yz
 rbcdBfCTw7AELrPqMH46OFVz1Wp7aRVVDOlA4M3JIe8byXbilfLmU+RNOGhCppsItPl366hYT
 1Rzzg+Z+W8+lJiQmyL1APs8DO/sonS7rJS3NPl9SllPuY4iZu1WlMNA9rXuiIEVcfXrJAeBcB
 EQs1AG36RA82IS0+v6jn0kJdOMnWQhmGhJD+WmTSgMz4dD7GhcBuuC0Icyq05zA2x4OsQXeoG
 ClifDjAkYABS2w8HZxiEP1m7Rkiq7yoevl8E6Sqw1E6DMAS0GMq4UBu3mHvR6AZp5skwwPasJ
 VJHJ/AO7o/ou714a2y2t/3ihPPOBSRaZJA21BqASQuhrDdu8jFuSeB1Qobt0kN8QdsRb2UM68
 ZK/Y2CoYfyp5A6osao/U4NkvACs3UHKCd9i2C93rEzmpHJMLy4Z/VLeLPNYyyHkAEy1lq5qLr
 tLaI0OBRplaDxoXHs1kFblwQ563bt9lSbM+OdNPOB7g2iMGbOlhCX4EArUiM2HWCrc3dXNHHD
 zolsFbv94WKahHnebCS7R8vy/t714NVSp00x6iyvZccRMGLYserAYIAJ36mRyxtulcDpDavJ9
 I2bN/XmeQ9ZZMiEunN8vjlBufAQ2N0TsrjinYHC8mhOjLkDooeP7IOCn/86p4Rmrgu/gohI9u
 iaBGnRnS1tCT1ESDEJDpPaXUZ55STp4yLOEXG0hLmatFbCe80a273t4MLvntAWeEVG5DZavCg
 YkPdFp1HaeDQ0CJtEQa30t816U1GxwHWIoPl9eLKPmBW1U8ZkhI8R3lCQ9S7csuhxVZ0+r4Bk
 f6vjldi0tc2X1PpjHAhbDmuRaYBEMH+kAzECtoRhc+RGw4NlCt7J/gXUIJBM88VvZ/adotmy/
 bakzvEZJW15O/M02YELtNuUkXcJQPkjgzXoGeWTbNTwuGIbLcPUQVllz/citNJIN4tfpJS31e
 M0pHkoeQhlO2YtKfHA5b9mpj7PX6pfsSrsGrTK1i+Qbl2RG03/612FY6NdECuHmt96+laU2VU
 de6a6x5s41CZ00b+WYAtj5xmb9+QMymtdT3CYPXR8hQJdG/vb3OLcDAySKTaEmwF5GA36adme
 yRWXcez7lBfrFka9XQpkp+y5E9zvt+IBhOXWwrHiBYFlBmHsCWJ7iNFV9mPQnyMjS8oCtadV9
 SpigFzcHrqB53HTe+AmRZvORxLXbltZfiK5B8tQc9nuYUVlT3FKInICVaTqZxhuaMzsyKX0CC
 dhn6IlafDn0CfrzALm012FAmC8FmmsPlj84er6d97htJJr1KkiKKOlJX8LoerqIPymviWIcFY
 JP4gOjJHIptA/2trZsnd5Yaqe+3ilqfc7urM3sHWP/7VKNl3WG7lFfI2T1vGJ8LQRU8j5htog
 IVR6V8CDM86mLU9hujTgxfR6S16TgRgXYdbCEFyFWXLISsZgWGaNuxvbj8cWA5FId8HLFPuTU
 0sgFN6C5lNwOqOaQcposH+ySSL5Ku01YThDQ4JspSQYM996F4e5K1oV6jXS9s9yx6BaWaB4qw
 oZzm3Zl90vxavQJv09Iq3AslT3jggoN6Z3qzuAe4lz4OgKLQFKyF24QVHrzMWvxsMEAas+Cgf
 PsZLy5pZ2VeIlbNNEpPl2AHoW0FYXo1JNUGV33Q4Tvbiq4kXBAuYCP/OB8HQKa8gfIvBzOAXe
 bPk0dwR07k4TUQ0/bfp2PHjkwmcy+AxtmIYxdRk04auaIy0W8LjB6cLofYV5WhkBhD3J4CO2c
 4kYw88ZDt2kV+QxPZsvisIiIkfDaFs6kTznKqjTvtM0MXjc5HPhghEp3NkLabqEimJA4GMqfZ
 qbvZbxFrdFSSz9dQLaXKsSkY5k8zNM8H0jdRdF1ChTeRH3uT9gbWW/BzBuDyf8QY3cOtm14ci
 PDNyJP7RcuSjPSOfTKD6yP0iVN8r2qb2Z9vydTk7lxrFWgtzAcoBGY9Bz3kwIkjYBdIWt3jAt
 1JBLCe8AhCB2mzeLClrAaArpGDK0EVZx5Nb9hgTy77S4HlnEgdslWS2bNuc5SPURiSMPj+sTJ
 jLFgxCkCVOzNX513DIYCtrEPSKlLDgrywZNS7ombtD+957m1gd1+XsurNLL9NSXs61im9N1Ty
 MY85o6wvPrRzxi3NUma9jfvKmmBmSm96JNiK0vJDg0nIy9XcoGqF3e23ntC93FyGcvvR0sLg1
 z5ThGBeiw2M36vaSWsNuqweY+rmV/B+lkBy/QIeX7m4k0VaZXr2R5El9ZCvwreytaozCRXuWZ
 zwD6lagvuyIvjDx1JPi+7158qfhiZNjddO83UKv8DwsXl87KXNHNpoNtAgldW80SbarjTuLPl
 GLvpvcfcTlqEh9l5cK11rwOY7fOTb9s0MqXy4NMuK1pasAlcCp3qRpjsZCnsEEaZM6eWK1QIm
 qWwD/0vn8d7tc58hdW29fnH0nxW9KLo=

This is a multi-part message in MIME format.

--nextPart5nLgcHdvQ8OxIoaNmrSu3A
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Friday, 4. December 2026 06:55:05 CET Mika Westerberg wrote:
> Hi,
>=20
> On Thu, Dec 03, 2026 at 07:46:35PM +0100, Achim L=C3=B6bbert wrote:
> > On Thursday, 3. Dezember 2026 18:28:10 CET Mika Westerberg wrote:
> > > On Thu, Dec 03, 2026 at 06:22:15PM +0100, Achim L=C3=B6bbert wrote:
> > > > The patch does not apply for some reason, at least partly. Same res=
ult
> > > > for
> > > > gentoo git-sources (7.4-rc5) as well as on the git respository you
> > > > specified:
> > > >=20
> > > > $ git clone https://git.kernel.org/pub/scm/linux/kernel/git/westeri/
> > > > thunderbolt.git
> > > > $ cd thunderbolt
> > > > $ patch -p1 --dry-run <
> > > > ~/work/patches/linux-usb/0002-thunderbolt-Re-plug-
> > > > ASM4242-DP-tunnels-once-system-r.patch
> > > > checking file drivers/thunderbolt/tb.c
> > > > Hunk #1 succeeded at 3134 (offset -32 lines).
> > > > Hunk #2 FAILED at 3225.
> > > > 1 out of 2 hunks FAILED
> > > >=20
> > > > Wonder why hunk #1 succeeds and #2 fails and thought better ask bef=
ore
> > > > strange results are generated.
> > >=20
> > > You need to check out the "next" branch:
> > >  $ git checkout next
> > >=20
> > > then apply the patch.
> >=20
> > Thanks, that applies and builds now.
> > Testing from console without kde-plasma/wayland:
> >=20
> > First 'cat mem | sudo tee /sys/power/state' resulted in: Device or
> > resource
> > busy, monitor went dark and entered power saving mode. PC stayed on. No
> > clue why.
> >=20
> > Second try: PC fall asleep and monitor entered power saving mode. After
> > keypress PC resumed but screen stayed black in power saving, even after
> > multiple key presses and waiting for a minute.
> >=20
> > In both cases I had to remotely ssh and manually active my hook script =
and
> > run it twice (pre/unbind & post/bind) to make the monitor wake up again.
> > Log attached.
> >=20
> > DP2/status was disconnected in last case. I think it was connected with
> > last log yesterday.
> >=20
> > [    0.000000] Linux version 7.4.0-rc5-x86_64 (root@dt8)
> > (x86_64-pc-linux-gnu-gcc (Gentoo 16.2.1_p20260926 p1) 16.2.1 20260926,
> > GNU ld (Gentoo 2.47 p1) 2.47.0) #2 SMP PREEMPT_DYNAMIC Thu Dec  3
> > 19:06:44 CET 2026
> Can you check that you are running the actual branch with the patch
> applied? The above and the dmesg looks like you are not.

Sorry too much in hurry yesterday that I didn't notice that the build took =
the=20
sources from the distro. It was not enough to just cd into the git clone=20
directory but needed to explicitly specify that on the command line:
$ genkernel --kerneldir=3D<path to git clone> --kernel-config=3D<my config>

Please check that attached new log contains the expected code.
In the git clone dir, make kernelversion prints 7.4.0-rc2. That' also in th=
e=20
dmesg 1st line now, so hopefully this is ok now.

On the console I ran 5 suspend resume cycles (with hook script disabled):

#1: Device or resource busy. Still no clue why. dmesg shows:
[   90.162280] ACPI: PM: Preparing to enter system sleep state S3
[   90.465226] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   90.472301] ACPI: PM: Saving platform NVS memory
[   90.472513] Disabling non-boot CPUs ...
[   90.472515] Wakeup pending. Abort CPU freeze
[   90.472515] Non-boot CPUs are not disabled
[   90.472533] ACPI: PM: Waking up from system sleep state S3

#2: PC actually enters S3 sleep state and monitor enters power saving state.
     On keypress everything wakes up and screen turns on after ~5-6 seconds.

#3: as #1, Device or resource busy
#4: as #2, ok
#5: as #2, ok

That looks good to me, although I have no explanation which wakeup pending=
=20
disturbs entering sleep. On the net I found hints how to disable some wakeu=
ps,=20
so this seems to be a common issue which I have not investigated yet.

One more observation: after 1st successful suspend/resume cycle ethernet dr=
ops=20
from 1Gbps to 100Mbps and starts lagging my remote typing on ssh connection=
=2E=20
Not sure if this is related, but I never had that and wanted to mention it:

[  154.633682] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occur=
red=20
from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  154.633709] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
=20
control off

BR, Achim
--nextPart5nLgcHdvQ8OxIoaNmrSu3A
Content-Disposition: attachment; filename="tb-resume-bug-dmesg.12.txt"
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"; name="tb-resume-bug-dmesg.12.txt"

[    0.000000] Linux version 7.4.0-rc2-x86_64+ (root@dt8) (x86_64-pc-linux=
-gnu-gcc (Gentoo 16.2.1_p20260926 p1) 16.2.1 20260926, GNU ld (Gentoo 2.47=
 p1) 2.47.0) #2 SMP PREEMPT_DYNAMIC Fri Dec  4 08:23:45 CET 2026
[    0.000000] Command line:  dolvm crypt_root=3DLABEL=3Ddt8-luks root=3DL=
ABEL=3Ddt8-root resume=3DLABEL=3Ddt8-swap log_buf_len=3D1M drm.debug=3D0x1=
06 thunderbolt.dyndbg=3D+p
[    0.000000] BIOS-provided physical RAM map:
[    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009ffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x00000000000a0000-0x00000000000fffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000000100000-0x00000000099fefff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x00000000099ff000-0x0000000009ffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x000000000a000000-0x000000000a1fffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x000000000a200000-0x000000000a23bfff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x000000000a23c000-0x000000000affffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x000000000b000000-0x000000000b020fff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x000000000b021000-0x0000000087c2bfff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x0000000087c2c000-0x0000000095dabfff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000095dac000-0x0000000097dabfff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x0000000097dac000-0x0000000097ffefff]  ACP=
I data
[    0.000000] BIOS-e820: [mem 0x0000000097fff000-0x00000000988b9fff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x00000000988ba000-0x00000000988bafff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x00000000988bb000-0x0000000099e83fff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x0000000099e84000-0x0000000099e85fff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x0000000099e86000-0x0000000099ff9fff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x0000000099ffa000-0x0000000099ffcfff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000099ffd000-0x0000000099ffffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x000000009a000000-0x000000009bffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x000000009c000000-0x000000009d78ffff]
[    0.000000] BIOS-e820: [mem 0x000000009d790000-0x000000009d7effff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x000000009d7f0000-0x000000009d7f4fff]
[    0.000000] BIOS-e820: [mem 0x000000009d7f5000-0x000000009fffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x00000000a0000000-0x00000000dfffffff]
[    0.000000] BIOS-e820: [mem 0x00000000e0000000-0x00000000efffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x00000000f0000000-0x00000000f6ffffff]
[    0.000000] BIOS-e820: [mem 0x00000000f7000000-0x00000000ffffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000100000000-0x0000000fde2fffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [gap 0x0000000fde300000-0x0000000fdf33ffff]
[    0.000000] BIOS-e820: [mem 0x0000000fdf340000-0x00000010801fffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x0000001080200000-0x000000fcffffffff]
[    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff]  dev=
ice reserved
[    0.000000] NX (Execute Disable) protection: active
[    0.000000] APIC: Static calls initialized
[    0.000000] efi: EFI v2.11 by American Megatrends
[    0.000000] efi: ACPI=3D0x97d92000 ACPI 2.0=3D0x97d92014 TPMFinalLog=3D=
0x97d5e000 SMBIOS=3D0x8da1f000 SMBIOS 3.0=3D0x8da1e000 MEMATTR=3D0x833de01=
8 ESRT=3D0x81568c18 RNG=3D0x97e22018 TPMEventLog=3D0x97e1b018=20
[    0.000000] random: crng init done
[    0.000000] efi: Remove mem291: MMIO range=3D[0xe0000000-0xefffffff] (2=
56MB) from e820 map
[    0.000000] e820: remove [mem 0xe0000000-0xefffffff] device reserved
[    0.000000] efi: Remove mem292: MMIO range=3D[0xf7000000-0xfedfffff] (1=
26MB) from e820 map
[    0.000000] e820: remove [mem 0xf7000000-0xfedfffff] device reserved
[    0.000000] efi: Not removing mem293: MMIO range=3D[0xfee00000-0xfee00f=
ff] (4KB) from e820 map
[    0.000000] efi: Remove mem294: MMIO range=3D[0xfee01000-0xffffffff] (1=
7MB) from e820 map
[    0.000000] e820: remove [mem 0xfee01000-0xffffffff] device reserved
[    0.000000] efi: Remove mem296: MMIO range=3D[0x1060000000-0x10801fffff=
] (514MB) from e820 map
[    0.000000] e820: remove [mem 0x1060000000-0x10801fffff] device reserve=
d
[    0.000000] DMI: SMBIOS 3.8.0 present.
[    0.000000] DMI: Gigabyte Technology Co., Ltd. X870 AORUS ELITE WIFI7 I=
CE/X870 AORUS ELITE WIFI7 ICE, BIOS F13e 10/19/2026
[    0.000000] DMI: Memory slots populated: 2/4
[    0.000000] tsc: Fast TSC calibration using PIT
[    0.000000] tsc: Detected 4200.098 MHz processor
[    0.000068] e820: update [mem 0x00000000-0x00000fff] System RAM =3D=3D>=
 device reserved
[    0.000070] e820: remove [mem 0x000a0000-0x000fffff] System RAM
[    0.000075] last_pfn =3D 0xfde300 max_arch_pfn =3D 0x400000000
[    0.000078] MTRR map: 7 entries (3 fixed + 4 variable; max 20), built f=
rom 9 variable MTRRs
[    0.000079] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- W=
T =20
[    0.000229] last_pfn =3D 0x9a000 max_arch_pfn =3D 0x400000000
[    0.002511] esrt: Reserving ESRT space from 0x0000000081568c18 to 0x000=
0000081568c50.
[    0.002516] e820: update [mem 0x81568000-0x81568fff] System RAM =3D=3D>=
 device reserved
[    0.002542] Using GB pages for direct mapping
[    0.003556] printk: log buffer data + meta data: 1048576 + 3670016 =3D =
4718592 bytes
[    0.003556] printk: early log buf free: 257240(98%)
[    0.003557] Secure boot enabled
[    0.003559] ACPI: Early table checksum verification disabled
[    0.003561] ACPI: RSDP 0x0000000097D92014 000024 (v02 ALASKA)
[    0.003563] ACPI: XSDT 0x0000000097D91728 00012C (v01 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003566] ACPI: FACP 0x0000000097FE7000 000114 (v06 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003569] ACPI: DSDT 0x0000000097F63000 079C80 (v02 ALASKA A M I    0=
1072009 INTL 20230628)
[    0.003570] ACPI: FACS 0x0000000097D8E000 000040
[    0.003571] ACPI: _SDM 0x00000000988BA000 000055 (v03 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003572] ACPI: HWIN 0x0000000097FFE000 00006C (v00 GBT    AMD      0=
0050000 AMI  01000013)
[    0.003573] ACPI: SSDT 0x0000000097FF2000 00B10F (v02 GBT    GSWApp   0=
0000001 INTL 20230628)
[    0.003575] ACPI: SSDT 0x0000000097FE9000 00837C (v02 AMD    Splinter 0=
0000002 MSFT 04000000)
[    0.003576] ACPI: SSDT 0x0000000097FE8000 000221 (v02 ALASKA CPUSSDT  0=
1072009 AMI  01072009)
[    0.003577] ACPI: FIDT 0x0000000097FE1000 00009D (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003578] ACPI: MCFG 0x0000000097FE0000 00003C (v01 ALASKA A M I    0=
1072009 MSFT 00010013)
[    0.003580] ACPI: HPET 0x0000000097FDF000 000038 (v01 ALASKA A M I    0=
1072009 AMI  00000005)
[    0.003581] ACPI: WDRT 0x0000000097FDE000 000047 (v01 ALASKA A M I    0=
1072009 AMI  00000005)
[    0.003582] ACPI: FPDT 0x0000000097FDD000 000044 (v01 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003583] ACPI: VFCT 0x0000000097FE2000 004284 (v01 ALASKA A M I    0=
0000001 AMD  33504F47)
[    0.003584] ACPI: SSDT 0x0000000097F5C000 00547E (v02 AMD    AMD CPU  0=
0000001 AMD  00000001)
[    0.003585] ACPI: BGRT 0x0000000097F62000 000038 (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003586] ACPI: TPM2 0x0000000097F5B000 00004C (v04 ALASKA A M I    0=
0000001 AMI  00000000)
[    0.003588] ACPI: SSDT 0x0000000097F5A000 000CDE (v02 AMD    OEMACP   0=
0000001 INTL 20230628)
[    0.003589] ACPI: WPBT 0x0000000097E4E000 000034 (v01 ALASKA A M I    0=
0000001 GBT  25021100)
[    0.003590] ACPI: SSDT 0x0000000097E40000 00D2AE (v02 AMD    DISCUSB4 0=
0000002 INTL 20230628)
[    0.003591] ACPI: SSDT 0x0000000097E3F000 0006D4 (v02 AMD    CPMWLRC  0=
0000001 INTL 20230628)
[    0.003592] ACPI: SSDT 0x0000000097E3D000 00169E (v02 AMD    CPMDFIG2 0=
0000001 INTL 20230628)
[    0.003593] ACPI: SSDT 0x0000000097E3A000 002AA6 (v02 AMD    CDFAAIG2 0=
0000001 INTL 20230628)
[    0.003595] ACPI: SSDT 0x0000000097E30000 0098A6 (v02 AMD    CPMCMN   0=
0000001 INTL 20230628)
[    0.003596] ACPI: SSDT 0x0000000097E2D000 0026D3 (v02 AMD    AOD      0=
0000001 INTL 20230628)
[    0.003597] ACPI: MHSP 0x0000000097E2C000 0000C8 (v04 AMD    AGESA    2=
0505348 ?    00000001)
[    0.003598] ACPI: SSDT 0x0000000097E2B000 0000E5 (v02 MSFT   MHSP     0=
0000004 INTL 20230628)
[    0.003599] ACPI: WSMT 0x0000000097E2A000 000028 (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003601] ACPI: APIC 0x0000000097E29000 00015E (v06 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003602] ACPI: IVRS 0x0000000097E28000 0001FE (v02 AMD    AmdTable 0=
0000001 AMD  00000001)
[    0.003603] ACPI: SSDT 0x0000000097E27000 000500 (v02 AMD    MEMTOOL0 0=
0000002 INTL 20230628)
[    0.003604] ACPI: SSDT 0x0000000097E26000 0009D0 (v02 AMD    CPMMSOSC 0=
0000001 INTL 20230628)
[    0.003605] ACPI: SSDT 0x0000000097E25000 00047C (v02 AMD    AMDWOV   0=
0000001 INTL 20230628)
[    0.003606] ACPI: SSDT 0x0000000097E24000 000FFD (v02 AMD    CPMACPV5 0=
0000001 INTL 20230628)
[    0.003607] ACPI: SSDT 0x0000000097E23000 00044E (v02 AMD    AmdTable 0=
0000001 INTL 20230628)
[    0.003608] ACPI: Reserving FACP table memory at [mem 0x97fe7000-0x97fe=
7113]
[    0.003609] ACPI: Reserving DSDT table memory at [mem 0x97f63000-0x97fd=
cc7f]
[    0.003610] ACPI: Reserving FACS table memory at [mem 0x97d8e000-0x97d8=
e03f]
[    0.003610] ACPI: Reserving _SDM table memory at [mem 0x988ba000-0x988b=
a054]
[    0.003611] ACPI: Reserving HWIN table memory at [mem 0x97ffe000-0x97ff=
e06b]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97ff2000-0x97ff=
d10e]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97fe9000-0x97ff=
137b]
[    0.003612] ACPI: Reserving SSDT table memory at [mem 0x97fe8000-0x97fe=
8220]
[    0.003612] ACPI: Reserving FIDT table memory at [mem 0x97fe1000-0x97fe=
109c]
[    0.003613] ACPI: Reserving MCFG table memory at [mem 0x97fe0000-0x97fe=
003b]
[    0.003613] ACPI: Reserving HPET table memory at [mem 0x97fdf000-0x97fd=
f037]
[    0.003613] ACPI: Reserving WDRT table memory at [mem 0x97fde000-0x97fd=
e046]
[    0.003614] ACPI: Reserving FPDT table memory at [mem 0x97fdd000-0x97fd=
d043]
[    0.003614] ACPI: Reserving VFCT table memory at [mem 0x97fe2000-0x97fe=
6283]
[    0.003614] ACPI: Reserving SSDT table memory at [mem 0x97f5c000-0x97f6=
147d]
[    0.003615] ACPI: Reserving BGRT table memory at [mem 0x97f62000-0x97f6=
2037]
[    0.003615] ACPI: Reserving TPM2 table memory at [mem 0x97f5b000-0x97f5=
b04b]
[    0.003616] ACPI: Reserving SSDT table memory at [mem 0x97f5a000-0x97f5=
acdd]
[    0.003616] ACPI: Reserving WPBT table memory at [mem 0x97e4e000-0x97e4=
e033]
[    0.003616] ACPI: Reserving SSDT table memory at [mem 0x97e40000-0x97e4=
d2ad]
[    0.003617] ACPI: Reserving SSDT table memory at [mem 0x97e3f000-0x97e3=
f6d3]
[    0.003617] ACPI: Reserving SSDT table memory at [mem 0x97e3d000-0x97e3=
e69d]
[    0.003618] ACPI: Reserving SSDT table memory at [mem 0x97e3a000-0x97e3=
caa5]
[    0.003618] ACPI: Reserving SSDT table memory at [mem 0x97e30000-0x97e3=
98a5]
[    0.003619] ACPI: Reserving SSDT table memory at [mem 0x97e2d000-0x97e2=
f6d2]
[    0.003619] ACPI: Reserving MHSP table memory at [mem 0x97e2c000-0x97e2=
c0c7]
[    0.003619] ACPI: Reserving SSDT table memory at [mem 0x97e2b000-0x97e2=
b0e4]
[    0.003620] ACPI: Reserving WSMT table memory at [mem 0x97e2a000-0x97e2=
a027]
[    0.003620] ACPI: Reserving APIC table memory at [mem 0x97e29000-0x97e2=
915d]
[    0.003621] ACPI: Reserving IVRS table memory at [mem 0x97e28000-0x97e2=
81fd]
[    0.003621] ACPI: Reserving SSDT table memory at [mem 0x97e27000-0x97e2=
74ff]
[    0.003622] ACPI: Reserving SSDT table memory at [mem 0x97e26000-0x97e2=
69cf]
[    0.003622] ACPI: Reserving SSDT table memory at [mem 0x97e25000-0x97e2=
547b]
[    0.003622] ACPI: Reserving SSDT table memory at [mem 0x97e24000-0x97e2=
4ffc]
[    0.003623] ACPI: Reserving SSDT table memory at [mem 0x97e23000-0x97e2=
344d]
[    0.004822] ACPI: PM-Timer IO Port: 0x808
[    0.004826] ACPI: LAPIC_NMI (acpi_id[0xff] high edge lint[0x1])
[    0.004839] IOAPIC[0]: apic_id 32, version 33, address 0xfec00000, GSI =
0-23
[    0.004843] IOAPIC[1]: apic_id 33, version 33, address 0xfec01000, GSI =
24-55
[    0.004844] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
[    0.004845] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 low level)
[    0.004847] ACPI: Using ACPI (MADT) for SMP configuration information
[    0.004848] ACPI: HPET id: 0x10228201 base: 0xfed00000
[    0.004853] e820: update [mem 0x82861000-0x828b7fff] System RAM =3D=3D>=
 device reserved
[    0.004860] CPU topo: Max. logical packages:   1
[    0.004861] CPU topo: Max. logical nodes:      1
[    0.004861] CPU topo: Num. nodes per package:  1
[    0.004862] CPU topo: Max. logical dies:       1
[    0.004863] CPU topo: Max. dies per package:   1
[    0.004865] CPU topo: Max. threads per core:   2
[    0.004866] CPU topo: Num. cores per package:     8
[    0.004866] CPU topo: Num. threads per package:  16
[    0.004866] CPU topo: Allowing 16 present CPUs plus 0 hotplug CPUs
[    0.004878] PM: hibernation: Registered nosave memory: [mem 0x00000000-=
0x00000fff]
[    0.004879] PM: hibernation: Registered nosave memory: [mem 0x000a0000-=
0x000fffff]
[    0.004880] PM: hibernation: Registered nosave memory: [mem 0x099ff000-=
0x09ffffff]
[    0.004881] PM: hibernation: Registered nosave memory: [mem 0x0a200000-=
0x0a23bfff]
[    0.004882] PM: hibernation: Registered nosave memory: [mem 0x0b000000-=
0x0b020fff]
[    0.004883] PM: hibernation: Registered nosave memory: [mem 0x81568000-=
0x81568fff]
[    0.004884] PM: hibernation: Registered nosave memory: [mem 0x82861000-=
0x828b7fff]
[    0.004884] PM: hibernation: Registered nosave memory: [mem 0x87c2c000-=
0x97ffefff]
[    0.004885] PM: hibernation: Registered nosave memory: [mem 0x988ba000-=
0x988bafff]
[    0.004886] PM: hibernation: Registered nosave memory: [mem 0x99e84000-=
0x99e85fff]
[    0.004887] PM: hibernation: Registered nosave memory: [mem 0x99ffa000-=
0x99ffcfff]
[    0.004888] PM: hibernation: Registered nosave memory: [mem 0x9a000000-=
0xffffffff]
[    0.004889] [gap 0xa0000000-0xfedfffff] available for PCI devices
[    0.004890] Booting paravirtualized kernel on bare hardware
[    0.004892] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: =
0xffffffff, max_idle_ns: 19112604462750000 ns
[    0.011856] Zone ranges:
[    0.011856]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
[    0.011857]   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
[    0.011858]   Normal   [mem 0x0000000100000000-0x0000000fde2fffff]
[    0.011859]   Device   empty
[    0.011859] Movable zone start for each node
[    0.011860] Early memory node ranges
[    0.011860]   node   0: [mem 0x0000000000001000-0x000000000009ffff]
[    0.011860]   node   0: [mem 0x0000000000100000-0x00000000099fefff]
[    0.011861]   node   0: [mem 0x000000000a000000-0x000000000a1fffff]
[    0.011861]   node   0: [mem 0x000000000a23c000-0x000000000affffff]
[    0.011862]   node   0: [mem 0x000000000b021000-0x0000000087c2bfff]
[    0.011862]   node   0: [mem 0x0000000097fff000-0x00000000988b9fff]
[    0.011862]   node   0: [mem 0x00000000988bb000-0x0000000099e83fff]
[    0.011863]   node   0: [mem 0x0000000099e86000-0x0000000099ff9fff]
[    0.011863]   node   0: [mem 0x0000000099ffd000-0x0000000099ffffff]
[    0.011864]   node   0: [mem 0x0000000100000000-0x0000000fde2fffff]
[    0.011864] Initmem setup node 0 [mem 0x0000000000001000-0x0000000fde2f=
ffff]
[    0.012155] On node 0, zone DMA: 1 pages in unavailable ranges
[    0.012178] On node 0, zone DMA: 96 pages in unavailable ranges
[    0.012383] On node 0, zone DMA32: 1537 pages in unavailable ranges
[    0.012404] On node 0, zone DMA32: 60 pages in unavailable ranges
[    0.015241] On node 0, zone DMA32: 33 pages in unavailable ranges
[    0.015391] On node 0, zone DMA32: 33747 pages in unavailable ranges
[    0.015423] On node 0, zone DMA32: 1 pages in unavailable ranges
[    0.015425] On node 0, zone DMA32: 2 pages in unavailable ranges
[    0.015426] On node 0, zone DMA32: 3 pages in unavailable ranges
[    0.102330] On node 0, zone Normal: 24576 pages in unavailable ranges
[    0.102363] On node 0, zone Normal: 7424 pages in unavailable ranges
[    0.102371] setup_percpu: NR_CPUS:64 nr_cpumask_bits:16 nr_cpu_ids:16 n=
r_node_ids:1
[    0.102557] percpu: Embedded 61 pages/cpu s212992 r8192 d28672 u262144
[    0.102560] pcpu-alloc: s212992 r8192 d28672 u262144 alloc=3D1*2097152
[    0.102562] pcpu-alloc: [0] 00 01 02 03 04 05 06 07 [0] 08 09 10 11 12 =
13 14 15=20
[    0.102573] Kernel command line:  dolvm crypt_root=3DLABEL=3Ddt8-luks r=
oot=3DLABEL=3Ddt8-root resume=3DLABEL=3Ddt8-swap log_buf_len=3D1M drm.debu=
g=3D0x106 thunderbolt.dyndbg=3D+p
[    0.102626] Unknown kernel command line parameters "dolvm crypt_root=3D=
LABEL=3Ddt8-luks", will be passed to user space.
[    0.103531] Dentry cache hash table entries: 8388608 (order: 14, 671088=
64 bytes, linear)
[    0.103893] Inode-cache hash table entries: 4194304 (order: 13, 3355443=
2 bytes, linear)
[    0.103961] software IO TLB: area num 16.
[    0.105452] Built 1 zonelists, mobility grouping on.  Total pages: 1615=
2680
[    0.105454] mem auto-init: stack:off, heap alloc:off, heap free:off
[    0.160226] SLUB: HWalign=3D64, Order=3D0-3, MinObjects=3D0, CPUs=3D16,=
 Nodes=3D1
[    0.160288] Dynamic Preempt: full
[    0.160340] rcu: Preemptible hierarchical RCU implementation.
[    0.160341] rcu: 	RCU restricting CPUs from NR_CPUS=3D64 to nr_cpu_ids=
=3D16.
[    0.160342] 	Trampoline variant of Tasks RCU enabled.
[    0.160342] 	Tracing variant of Tasks RCU enabled.
[    0.160342] rcu: RCU calculated value of scheduler-enlistment delay is =
10 jiffies.
[    0.160343] rcu: Adjusting geometry for rcu_fanout_leaf=3D16, nr_cpu_id=
s=3D16
[    0.160352] RCU Tasks: Setting shift to 4 and lim to 1 rcu_task_cb_adju=
st=3D1 rcu_task_cpu_ids=3D16.
[    0.168233] NR_IRQS: 4352, nr_irqs: 1096, preallocated irqs: 16
[    0.168431] rcu: srcu_init: Setting srcu_struct sizes based on contenti=
on.
[    0.168461] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffff=
ff, max_idle_ns: 19112604462750000 ns
[    0.168565] Console: colour dummy device 80x25
[    0.168566] printk: legacy console [tty0] enabled
[    0.168743] ACPI: Core revision 20260408
[    0.169147] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff,=
 max_idle_ns: 133484873504 ns
[    0.169167] APIC: Switch to symmetric I/O mode setup
[    0.169387] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID00, rdevid:0xa0
[    0.169389] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID01, rdevid:0xa0
[    0.169390] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID02, rdevid:0xa0
[    0.169392] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID03, rdevid:0x98
[    0.169393] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID04, rdevid:0x98
[    0.169394] AMD-Vi: Using global IVHD EFR:0x246577efa2254afa, EFR2:0x0
[    0.171352] ..TIMER: vector=3D0x30 apic1=3D0 pin1=3D2 apic2=3D-1 pin2=
=3D-1
[    0.219172] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles=
: 0x3c8abd7e375, max_idle_ns: 440795206594 ns
[    0.219177] Calibrating delay loop (skipped), value calculated using ti=
mer frequency.. 8400.19 BogoMIPS (lpj=3D42000980)
[    0.219198] x86/cpu: User Mode Instruction Prevention (UMIP) activated
[    0.219275] LVT offset 1 assigned for vector 0xf9
[    0.219276] LVT offset 2 assigned for vector 0xf4
[    0.219464] Last level iTLB entries: 4KB 512, 2MB 512, 4MB 256
[    0.219466] Last level dTLB entries: 4KB 3072, 2MB 3072, 4MB 1536, 1GB =
0
[    0.219469] process: using mwait in idle threads
[    0.219472] mitigations: Enabled attack vectors: user_kernel, user_user=
, guest_host, guest_guest, SMT mitigations: auto
[    0.219476] Speculative Store Bypass: Mitigation: Speculative Store Byp=
ass disabled via prctl
[    0.219478] Transient Scheduler Attacks: Mitigation: Clear CPU buffers
[    0.219479] Spectre V2 : Mitigation: Enhanced / Automatic IBRS
[    0.219481] Spectre V2 : User space: Mitigation: STIBP always-on protec=
tion
[    0.219482] Speculative Return Stack Overflow: Mitigation: Safe RET
[    0.219483] VMSCAPE: Mitigation: IBPB before exit to userspace
[    0.219485] Spectre V1 : Mitigation: usercopy/swapgs barriers and __use=
r pointer sanitization
[    0.219488] Spectre V2 : mitigation: Enabling conditional Indirect Bran=
ch Prediction Barrier
[    0.219490] active return thunk: srso_alias_return_thunk
[    0.219501] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating poin=
t registers'
[    0.219503] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
[    0.219504] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
[    0.219505] x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'
[    0.219507] x86/fpu: Supporting XSAVE feature 0x040: 'AVX-512 Hi256'
[    0.219508] x86/fpu: Supporting XSAVE feature 0x080: 'AVX-512 ZMM_Hi256=
'
[    0.219509] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys U=
ser registers'
[    0.219510] x86/fpu: Supporting XSAVE feature 0x800: 'Control-flow User=
 registers'
[    0.219511] x86/fpu: Supporting XSAVE feature 0x1000: 'Control-flow Ker=
nel registers (KVM only)'
[    0.219513] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
[    0.219514] x86/fpu: xstate_offset[5]:  832, xstate_sizes[5]:   64
[    0.219516] x86/fpu: xstate_offset[6]:  896, xstate_sizes[6]:  512
[    0.219517] x86/fpu: xstate_offset[7]: 1408, xstate_sizes[7]: 1024
[    0.219518] x86/fpu: xstate_offset[9]: 2432, xstate_sizes[9]:    8
[    0.219519] x86/fpu: xstate_offset[11]: 2440, xstate_sizes[11]:   16
[    0.219520] x86/fpu: xstate_offset[12]: 2456, xstate_sizes[12]:   24
[    0.219521] x86/fpu: Enabled xstate features 0x1ae7, context size is 24=
80 bytes, using 'compacted' format.
[    0.248432] pid_max: default: 32768 minimum: 301
[    0.248530] VFS: Disk quotas dquot_6.6.0
[    0.248534] VFS: Dquot-cache hash table entries: 512 (4096 bytes)
[    0.248577] Mount-cache hash table entries: 131072 (order: 8, 1048576 b=
ytes, linear)
[    0.248607] Mountpoint-cache hash table entries: 131072 (order: 8, 1048=
576 bytes, linear)
[    0.248687] VFS: Finished mounting rootfs on nullfs
[    0.369078] smpboot: CPU0: AMD Ryzen 7 8700G w/ Radeon 780M Graphics (f=
amily: 0x19, model: 0x75, stepping: 0x2)
[    0.369175] Performance Events: Fam17h+ 16-deep LBR, core perfctr, AMD =
PMU driver.
[    0.369175] ... version:                   2
[    0.369175] ... bit width:                 48
[    0.369175] ... generic counters:          6
[    0.369175] ... generic bitmap:            000000000000003f
[    0.369175] ... fixed-purpose counters:    0
[    0.369175] ... fixed-purpose bitmap:      0000000000000000
[    0.369175] ... value mask:                0000ffffffffffff
[    0.369175] ... max period:                00007fffffffffff
[    0.369175] ... global_ctrl mask:          000000000000003f
[    0.369175] signal: max sigframe size: 3376
[    0.369175] rcu: Hierarchical SRCU implementation.
[    0.369175] rcu: 	Max phase no-delay instances is 1000.
[    0.369175] Timer migration: 2 hierarchy levels; 8 children per group; =
2 crossnode level
[    0.369175] smp: Bringing up secondary CPUs ...
[    0.369175] smpboot: x86: Booting SMP configuration:
[    0.369175] .... node  #0, CPUs:        #1  #2  #3  #4  #5  #6  #7  #8 =
 #9 #10 #11 #12 #13 #14 #15
[    0.381176] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[    0.391176] smp: Brought up 1 node, 16 CPUs
[    0.391176] smpboot: Total of 16 processors activated (134403.13 BogoMI=
PS)
[    0.391176] Memory: 63199176K/64610720K available (25362K kernel code, =
4191K rwdata, 16228K rodata, 20944K init, 3456K bss, 1398224K reserved, 0K=
 cma-reserved)
[    0.391176] devtmpfs: initialized
[    0.391176] x86/mm: Memory block size: 128MB
[    0.406615] ACPI: PM: Registering ACPI NVS region [mem 0x0a200000-0x0a2=
3bfff] (245760 bytes)
[    0.406615] ACPI: PM: Registering ACPI NVS region [mem 0x95dac000-0x97d=
abfff] (33554432 bytes)
[    0.406615] ACPI: PM: Registering ACPI NVS region [mem 0x988ba000-0x988=
bafff] (4096 bytes)
[    0.406615] ACPI: PM: Registering ACPI NVS region [mem 0x99e84000-0x99e=
85fff] (8192 bytes)
[    0.406615] posixtimers hash table entries: 8192 (order: 5, 131072 byte=
s, linear)
[    0.406615] futex hash table entries: 4096 (262144 bytes on 1 NUMA node=
s, total 256 KiB, linear).
[    0.406615] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.406615] DMA: preallocated 4096 KiB GFP_KERNEL pool for atomic alloc=
ations
[    0.406615] DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA pool for atom=
ic allocations
[    0.406615] DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA32 pool for at=
omic allocations
[    0.406615] audit: initializing netlink subsys (disabled)
[    0.406615] audit: type=3D2000 audit(1796376024.230:1): state=3Dinitial=
ized audit_enabled=3D0 res=3D1
[    0.406615] thermal_sys: Registered thermal governor 'bang_bang'
[    0.406615] thermal_sys: Registered thermal governor 'step_wise'
[    0.406615] thermal_sys: Registered thermal governor 'user_space'
[    0.406615] thermal_sys: Registered thermal governor 'power_allocator'
[    0.406615] cpuidle: using governor ladder
[    0.406615] cpuidle: using governor menu
[    0.416262] efi: Freeing EFI boot services memory: 130216K
[    0.416267] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
[    0.416354] PCI: ECAM [mem 0xe0000000-0xefffffff] (base 0xe0000000) for=
 domain 0000 [bus 00-ff]
[    0.416371] PCI: Using configuration type 1 for base access
[    0.416464] ACPI: Added _OSI(Module Device)
[    0.416464] ACPI: Added _OSI(Processor Device)
[    0.416464] ACPI: Added _OSI(Processor Aggregator Device)
[    0.454633] ACPI: 18 ACPI AML tables successfully acquired and loaded
[    0.639992] ACPI: \_SB_: platform _OSC: OS support mask [006e7eff]
[    0.642200] ACPI: \_SB_: platform _OSC: OS control mask [006e7eff]
[    0.645434] ACPI: USB4 _OSC: OS supports USB3+ DisplayPort+ PCIe+ XDoma=
in+
[    0.645438] ACPI: USB4 _OSC: OS controls USB3+ DisplayPort+ PCIe+ XDoma=
in+
[    0.647481] ACPI: Interpreter enabled
[    0.647650] ACPI: PM: (supports S0 S3 S4 S5)
[    0.647653] ACPI: Using IOAPIC for interrupt routing
[    0.868930] PCI: Using host bridge windows from ACPI; if necessary, use=
 "pci=3Dnocrs" and report a bug
[    0.868935] PCI: Ignoring E820 reservations for host bridge windows
[    0.869731] ACPI: Enabled 10 GPEs in block 00 to 1F
[    0.873215] ACPI: \_SB_.PCI0.GP11.PWRS: New power resource
[    0.874294] ACPI: \_SB_.PCI0.GP11.SWUS.PWRS: New power resource
[    0.875362] ACPI: \_SB_.PCI0.GP12.PWRS: New power resource
[    0.876421] ACPI: \_SB_.PCI0.GP12.SWUS.PWRS: New power resource
[    0.878247] ACPI: \_SB_.PCI0.GP17.XHC0.P0U0: New power resource
[    0.880819] ACPI: \_SB_.PCI0.GP17.XHC1.P0U1: New power resource
[    0.884031] ACPI: \_SB_.PCI0.GP19.XHC3.PWRS: New power resource
[    0.886084] ACPI: \_SB_.PCI0.GP19.XHC4.PWRS: New power resource
[    0.888138] ACPI: \_SB_.PCI0.GP19.NHI0.PWRS: New power resource
[    0.889232] ACPI: \_SB_.PCI0.GP19.NHI1.PWRS: New power resource
[    0.889857] ACPI: \_SB_.PCI0.GPP1.P0NV: New power resource
[    0.890320] ACPI: \_SB_.PCI0.GPP5.PWRS: New power resource
[    0.890829] ACPI: \_SB_.PCI0.GPP5.UP00.PWRS: New power resource
[    0.891297] ACPI: \_SB_.PCI0.GPP5.UP00.DP00.PWRS: New power resource
[    0.892367] ACPI: \_SB_.PCI0.GPP5.UP00.DP08.PWRS: New power resource
[    0.892756] ACPI: \_SB_.PCI0.GPP5.UP00.DP08.EP00.PWRS: New power resour=
ce
[    0.893187] ACPI: \_SB_.PCI0.GPP5.UP00.DP10.PWRS: New power resource
[    0.893647] ACPI: \_SB_.PCI0.GPP5.UP00.DP10.WN00.PWRS: New power resour=
ce
[    0.894115] ACPI: \_SB_.PCI0.GPP5.UP00.DP18.PWRS: New power resource
[    0.894577] ACPI: \_SB_.PCI0.GPP5.UP00.DP18.LN00.PWRS: New power resour=
ce
[    0.895045] ACPI: \_SB_.PCI0.GPP5.UP00.DP20.PWRS: New power resource
[    0.896109] ACPI: \_SB_.PCI0.GPP5.UP00.DP28.PWRS: New power resource
[    0.896884] ACPI: \_SB_.PCI0.GPP5.UP00.DP28.EP00.PWRS: New power resour=
ce
[    0.897353] ACPI: \_SB_.PCI0.GPP5.UP00.DP30.PWRS: New power resource
[    0.898128] ACPI: \_SB_.PCI0.GPP5.UP00.DP30.EP00.PWRS: New power resour=
ce
[    0.898595] ACPI: \_SB_.PCI0.GPP5.UP00.DP38.PWRS: New power resource
[    0.899539] ACPI: \_SB_.PCI0.GPP5.UP00.DP38.EP00.PWRS: New power resour=
ce
[    0.900016] ACPI: \_SB_.PCI0.GPP5.UP00.DP40.PWRS: New power resource
[    0.900790] ACPI: \_SB_.PCI0.GPP5.UP00.DP40.EP00.PWRS: New power resour=
ce
[    0.901261] ACPI: \_SB_.PCI0.GPP5.UP00.DP48.PWRS: New power resource
[    0.901652] ACPI: \_SB_.PCI0.GPP5.UP00.DP48.EP00.PWRS: New power resour=
ce
[    0.902082] ACPI: \_SB_.PCI0.GPP5.UP00.DP50.PWRS: New power resource
[    0.902472] ACPI: \_SB_.PCI0.GPP5.UP00.DP50.EP00.PWRS: New power resour=
ce
[    0.902900] ACPI: \_SB_.PCI0.GPP5.UP00.DP58.PWRS: New power resource
[    0.903288] ACPI: \_SB_.PCI0.GPP5.UP00.DP58.EP00.PWRS: New power resour=
ce
[    0.903717] ACPI: \_SB_.PCI0.GPP5.UP00.DP60.PWRS: New power resource
[    0.904176] ACPI: \_SB_.PCI0.GPP5.UP00.DP60.XH00.PWRS: New power resour=
ce
[    0.912447] ACPI: \_SB_.PCI0.GPP5.UP00.DP68.PWRS: New power resource
[    0.912903] ACPI: \_SB_.PCI0.GPP5.UP00.DP68.SA00.PWRS: New power resour=
ce
[    0.914486] ACPI: \_SB_.PCI0.GPP6.PWRS: New power resource
[    0.915879] ACPI: \_SB_.PCI0.GPP6.U4UP.PWRS: New power resource
[    0.916833] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P0.PWRS: New power resource
[    0.917702] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P0.UP0D.PWRS: New power resour=
ce
[    0.919132] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P1.PWRS: New power resource
[    0.920333] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P1.UP1D.PWRS: New power resour=
ce
[    0.921267] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P2.PWRS: New power resource
[    0.922135] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P2.UXHC.PWRS: New power resour=
ce
[    0.925115] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P3.PWRS: New power resource
[    0.925990] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P3.UHI0.PWRS: New power resour=
ce
[    0.934576] ACPI: \_SB_.PRWL: New power resource
[    0.934615] ACPI: \_SB_.PRWB: New power resource
[    0.936373] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
[    0.936379] acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM Clo=
ckPM Segments MSI EDR HPX-Type3]
[    0.936620] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug SHPCHot=
plug PME AER PCIeCapability LTR DPC]
[    0.937696] PCI host bridge to bus 0000:00
[    0.937702] pci_bus 0000:00: root bus resource [io  0x0000-0x03af windo=
w]
[    0.937706] pci_bus 0000:00: root bus resource [io  0x03e0-0x0cf7 windo=
w]
[    0.937710] pci_bus 0000:00: root bus resource [io  0x03b0-0x03df windo=
w]
[    0.937713] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff windo=
w]
[    0.937717] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000dff=
ff window]
[    0.937721] pci_bus 0000:00: root bus resource [mem 0xf2000000-0xf6ffff=
ff window]
[    0.937725] pci_bus 0000:00: root bus resource [mem 0xf0000000-0xf1ffff=
ff window]
[    0.937728] pci_bus 0000:00: root bus resource [mem 0xa0000000-0xdfffff=
ff window]
[    0.937732] pci_bus 0000:00: root bus resource [mem 0x1060000000-0xfcff=
ffffff window]
[    0.937736] pci_bus 0000:00: root bus resource [bus 00-ff]
[    0.937739] acpi PNP0A08:00: OS native features: SHPCHotplug+ PCIeHotpl=
ug+ PME+ AER+ DPC+ LTR+
[    0.962296] pci 0000:00:00.0: [1022:14e8] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.962472] pci 0000:00:00.2: [1022:14e9] type 00 class 0x080600 conven=
tional PCI endpoint
[    0.962610] pci 0000:00:01.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.962744] pci 0000:00:01.2: [1022:14ed] type 01 class 0x060400 PCIe R=
oot Port
[    0.962761] pci 0000:00:01.2: PCI bridge to [bus 01]
[    0.962768] pci 0000:00:01.2:   bridge window [mem 0xddb00000-0xddbffff=
f]
[    0.962846] pci 0000:00:01.2: PME# supported from D0 D3hot D3cold
[    0.963038] pci 0000:00:02.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.963168] pci 0000:00:02.1: [1022:14ee] type 01 class 0x060400 PCIe R=
oot Port
[    0.963187] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    0.963194] pci 0000:00:02.1:   bridge window [io  0xf000-0xffff]
[    0.963198] pci 0000:00:02.1:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    0.963286] pci 0000:00:02.1: PME# supported from D0 D3hot D3cold
[    0.965300] pci 0000:00:02.2: [1022:14ee] type 01 class 0x060400 PCIe R=
oot Port
[    0.965323] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    0.965331] pci 0000:00:02.2:   bridge window [io  0x8000-0xdfff]
[    0.965335] pci 0000:00:02.2:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    0.965346] pci 0000:00:02.2:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    0.965441] pci 0000:00:02.2: PME# supported from D0 D3hot D3cold
[    0.989710] pci 0000:00:03.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.989860] pci 0000:00:04.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.990004] pci 0000:00:08.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.990128] pci 0000:00:08.1: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    0.990145] pci 0000:00:08.1: PCI bridge to [bus 72]
[    0.990150] pci 0000:00:08.1:   bridge window [io  0xe000-0xefff]
[    0.990155] pci 0000:00:08.1:   bridge window [mem 0xdd200000-0xdd7ffff=
f]
[    0.990163] pci 0000:00:08.1:   bridge window [mem 0xf800000000-0xf80ff=
fffff 64bit pref]
[    0.990172] pci 0000:00:08.1: enabling Extended Tags
[    0.990214] pci 0000:00:08.1: PME# supported from D0 D3hot D3cold
[    0.991465] pci 0000:00:08.2: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    0.991708] pci 0000:00:08.2: PCI bridge to [bus 73]
[    0.991746] pci 0000:00:08.2:   bridge window [mem 0xdda00000-0xddaffff=
f]
[    0.991754] pci 0000:00:08.2:   bridge window [mem 0xf810000000-0xf8100=
fffff 64bit pref]
[    0.991763] pci 0000:00:08.2: enabling Extended Tags
[    0.991804] pci 0000:00:08.2: PME# supported from D0 D3hot D3cold
[    0.991952] pci 0000:00:08.3: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    0.991969] pci 0000:00:08.3: PCI bridge to [bus 74]
[    0.991976] pci 0000:00:08.3:   bridge window [mem 0xdd800000-0xdd9ffff=
f]
[    0.991988] pci 0000:00:08.3: enabling Extended Tags
[    0.992030] pci 0000:00:08.3: PME# supported from D0 D3hot D3cold
[    0.992213] pci 0000:00:14.0: [1022:790b] type 00 class 0x0c0500 conven=
tional PCI endpoint
[    0.992373] pci 0000:00:14.3: [1022:790e] type 00 class 0x060100 conven=
tional PCI endpoint
[    0.992544] pci 0000:00:18.0: [1022:14f0] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.992598] pci 0000:00:18.1: [1022:14f1] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.992650] pci 0000:00:18.2: [1022:14f2] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.992702] pci 0000:00:18.3: [1022:14f3] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.992752] pci 0000:00:18.4: [1022:14f4] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.992806] pci 0000:00:18.5: [1022:14f5] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.992859] pci 0000:00:18.6: [1022:14f6] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.992909] pci 0000:00:18.7: [1022:14f7] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.993070] pci 0000:01:00.0: [144d:a80a] type 00 class 0x010802 PCIe E=
ndpoint
[    0.993106] pci 0000:01:00.0: BAR 0 [mem 0xddb00000-0xddb03fff 64bit]
[    0.993392] pci 0000:00:01.2: PCI bridge to [bus 01]
[    0.993528] pci 0000:02:00.0: [1022:43f4] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    0.993555] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    0.993563] pci 0000:02:00.0:   bridge window [io  0xf000-0xffff]
[    0.993568] pci 0000:02:00.0:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    0.993591] pci 0000:02:00.0: enabling Extended Tags
[    0.993662] pci 0000:02:00.0: PME# supported from D0 D3hot D3cold
[    0.998154] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    0.998393] pci 0000:03:00.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    0.998421] pci 0000:03:00.0: PCI bridge to [bus 04]
[    0.998451] pci 0000:03:00.0: enabling Extended Tags
[    0.998529] pci 0000:03:00.0: PME# supported from D0 D3hot D3cold
[    0.998903] pci 0000:03:02.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    0.998930] pci 0000:03:02.0: PCI bridge to [bus 05]
[    0.998938] pci 0000:03:02.0:   bridge window [io  0xf000-0xffff]
[    0.998943] pci 0000:03:02.0:   bridge window [mem 0xdd000000-0xdd0ffff=
f]
[    0.998967] pci 0000:03:02.0: enabling Extended Tags
[    0.999042] pci 0000:03:02.0: PME# supported from D0 D3hot D3cold
[    1.001064] pci 0000:03:03.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.001092] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.001102] pci 0000:03:03.0:   bridge window [mem 0xdca00000-0xdccffff=
f]
[    1.001126] pci 0000:03:03.0: enabling Extended Tags
[    1.001201] pci 0000:03:03.0: PME# supported from D0 D3hot D3cold
[    1.003128] pci 0000:03:04.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.003156] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.003186] pci 0000:03:04.0: enabling Extended Tags
[    1.003264] pci 0000:03:04.0: PME# supported from D0 D3hot D3cold
[    1.003636] pci 0000:03:05.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.003663] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.003693] pci 0000:03:05.0: enabling Extended Tags
[    1.003770] pci 0000:03:05.0: PME# supported from D0 D3hot D3cold
[    1.007339] pci 0000:03:06.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.007367] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.007397] pci 0000:03:06.0: enabling Extended Tags
[    1.007475] pci 0000:03:06.0: PME# supported from D0 D3hot D3cold
[    1.011045] pci 0000:03:07.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.011074] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.011104] pci 0000:03:07.0: enabling Extended Tags
[    1.011182] pci 0000:03:07.0: PME# supported from D0 D3hot D3cold
[    1.014753] pci 0000:03:08.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.014781] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.014811] pci 0000:03:08.0: enabling Extended Tags
[    1.014889] pci 0000:03:08.0: PME# supported from D0 D3hot D3cold
[    1.018457] pci 0000:03:0c.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.018485] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.018493] pci 0000:03:0c.0:   bridge window [mem 0xdcf00000-0xdcfffff=
f]
[    1.018516] pci 0000:03:0c.0: enabling Extended Tags
[    1.018569] pci 0000:03:0c.0: PME# supported from D0 D3hot D3cold
[    1.020654] pci 0000:03:0d.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.020683] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.020691] pci 0000:03:0d.0:   bridge window [mem 0xdce00000-0xdceffff=
f]
[    1.020714] pci 0000:03:0d.0: enabling Extended Tags
[    1.020767] pci 0000:03:0d.0: PME# supported from D0 D3hot D3cold
[    1.022556] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.022634] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.022768] pci 0000:05:00.0: [10ec:8125] type 00 class 0x020000 PCIe E=
ndpoint
[    1.022839] pci 0000:05:00.0: BAR 0 [io  0xf000-0xf0ff]
[    1.022848] pci 0000:05:00.0: BAR 2 [mem 0xdd000000-0xdd00ffff 64bit]
[    1.022855] pci 0000:05:00.0: BAR 4 [mem 0xdd010000-0xdd013fff 64bit]
[    1.023011] pci 0000:05:00.0: supports D1 D2
[    1.023014] pci 0000:05:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.039477] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.039728] pci 0000:06:00.0: [14c3:7925] type 00 class 0x028000 PCIe E=
ndpoint
[    1.039813] pci 0000:06:00.0: BAR 0 [mem 0xdca00000-0xdcbfffff 64bit]
[    1.039823] pci 0000:06:00.0: BAR 2 [mem 0xdcc00000-0xdcc07fff 64bit]
[    1.039976] pci 0000:06:00.0: PME# supported from D0 D3hot D3cold
[    1.059463] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.059582] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.059695] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.059810] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.059922] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.060033] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.060174] pci 0000:0c:00.0: [1022:43fc] type 00 class 0x0c0330 PCIe L=
egacy Endpoint
[    1.060226] pci 0000:0c:00.0: BAR 0 [mem 0xdcf00000-0xdcf07fff 64bit]
[    1.060245] pci 0000:0c:00.0: enabling Extended Tags
[    1.060326] pci 0000:0c:00.0: PME# supported from D0 D3hot D3cold
[    1.061786] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.061901] pci 0000:0d:00.0: [1022:43f6] type 00 class 0x010601 PCIe L=
egacy Endpoint
[    1.061952] pci 0000:0d:00.0: BAR 5 [mem 0xdce80000-0xdce803ff]
[    1.061956] pci 0000:0d:00.0: ROM [mem 0xdce00000-0xdce7ffff pref]
[    1.061966] pci 0000:0d:00.0: enabling Extended Tags
[    1.062024] pci 0000:0d:00.0: PME# supported from D0 D3hot D3cold
[    1.063258] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.063483] pci 0000:0e:00.0: [1b21:2421] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.063514] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.063523] pci 0000:0e:00.0:   bridge window [io  0x8000-0xdfff]
[    1.063528] pci 0000:0e:00.0:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.063541] pci 0000:0e:00.0:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.063640] pci 0000:0e:00.0: PME# supported from D0 D3hot D3cold
[    1.127957] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    1.128107] pci 0000:0f:00.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.128138] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.128147] pci 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[    1.128152] pci 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[    1.128165] pci 0000:0f:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[    1.128384] pci 0000:0f:00.0: PME# supported from D0 D3hot D3cold
[    1.150159] pci 0000:0f:01.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.150191] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.150200] pci 0000:0f:01.0:   bridge window [io  0x8000-0xafff]
[    1.150206] pci 0000:0f:01.0:   bridge window [mem 0xac000000-0xc3fffff=
f]
[    1.150219] pci 0000:0f:01.0:   bridge window [mem 0xb800000000-0xd7fff=
fffff 64bit pref]
[    1.150439] pci 0000:0f:01.0: PME# supported from D0 D3hot D3cold
[    1.162542] pci 0000:0f:02.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.162570] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.162578] pci 0000:0f:02.0:   bridge window [mem 0xdc400000-0xdc7ffff=
f]
[    1.162662] pci 0000:0f:02.0: PME# supported from D0 D3hot D3cold
[    1.186977] pci 0000:0f:03.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.187009] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.187018] pci 0000:0f:03.0:   bridge window [mem 0xdc000000-0xdc3ffff=
f]
[    1.187113] pci 0000:0f:03.0: PME# supported from D0 D3hot D3cold
[    1.211414] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.211685] pci 0000:10:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.211739] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.211986] pci 0000:10:00.0: supports D1 D2
[    1.211988] pci 0000:10:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.223131] pci 0000:10:00.0: 2.000 Gb/s available PCIe bandwidth, limi=
ted by 2.5 GT/s PCIe x1 link at 0000:0f:00.0 (capable of 8.000 Gb/s with 2=
.5 GT/s PCIe x4 link)
[    1.223317] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.223511] pci 0000:11:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.223565] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.223823] pci 0000:11:00.0: supports D1 D2
[    1.223826] pci 0000:11:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.224299] pci 0000:11:01.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.224353] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.224612] pci 0000:11:01.0: supports D1 D2
[    1.224614] pci 0000:11:01.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.225092] pci 0000:11:02.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.225155] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.225431] pci 0000:11:02.0: supports D1 D2
[    1.225434] pci 0000:11:02.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.225939] pci 0000:11:03.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.225996] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.226272] pci 0000:11:03.0: supports D1 D2
[    1.226274] pci 0000:11:03.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.226760] pci 0000:11:04.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.226814] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.227079] pci 0000:11:04.0: supports D1 D2
[    1.227081] pci 0000:11:04.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.227502] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.227595] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.227718] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.227815] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.227912] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.228011] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.228274] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.228379] pci 0000:70:00.0: [1b21:2426] type 00 class 0x0c0330 PCIe L=
egacy Endpoint
[    1.228419] pci 0000:70:00.0: BAR 0 [mem 0xdc400000-0xdc407fff 64bit]
[    1.228493] pci 0000:70:00.0: PME# supported from D0 D3hot D3cold
[    1.239531] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.239706] pci 0000:71:00.0: [1b21:2425] type 00 class 0x0c0340 PCIe L=
egacy Endpoint
[    1.239745] pci 0000:71:00.0: BAR 0 [mem 0xdc000000-0xdc03ffff 64bit]
[    1.239750] pci 0000:71:00.0: BAR 2 [mem 0xdc040000-0xdc04ffff 64bit]
[    1.239822] pci 0000:71:00.0: PME# supported from D0 D3hot D3cold
[    1.251098] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.251283] pci 0000:72:00.0: [1002:15bf] type 00 class 0x030000 PCIe L=
egacy Endpoint
[    1.251319] pci 0000:72:00.0: BAR 0 [mem 0xf800000000-0xf80fffffff 64bi=
t pref]
[    1.251325] pci 0000:72:00.0: BAR 2 [mem 0xdd200000-0xdd3fffff 64bit pr=
ef]
[    1.251329] pci 0000:72:00.0: BAR 4 [io  0xe000-0xe0ff]
[    1.251333] pci 0000:72:00.0: BAR 5 [mem 0xdd700000-0xdd77ffff]
[    1.251342] pci 0000:72:00.0: enabling Extended Tags
[    1.251422] pci 0000:72:00.0: PME# supported from D1 D2 D3hot D3cold
[    1.251650] pci 0000:72:00.1: [1002:1640] type 00 class 0x040300 PCIe L=
egacy Endpoint
[    1.251678] pci 0000:72:00.1: BAR 0 [mem 0xdd788000-0xdd78bfff]
[    1.251689] pci 0000:72:00.1: enabling Extended Tags
[    1.251731] pci 0000:72:00.1: PME# supported from D1 D2 D3hot D3cold
[    1.251873] pci 0000:72:00.2: [1022:15c7] type 00 class 0x108000 PCIe E=
ndpoint
[    1.251902] pci 0000:72:00.2: BAR 2 [mem 0xdd600000-0xdd6fffff]
[    1.251907] pci 0000:72:00.2: BAR 5 [mem 0xdd78c000-0xdd78dfff]
[    1.251915] pci 0000:72:00.2: enabling Extended Tags
[    1.252045] pci 0000:72:00.3: [1022:15b9] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.252074] pci 0000:72:00.3: BAR 0 [mem 0xdd500000-0xdd5fffff 64bit]
[    1.252085] pci 0000:72:00.3: enabling Extended Tags
[    1.252130] pci 0000:72:00.3: PME# supported from D0 D3hot D3cold
[    1.252290] pci 0000:72:00.4: [1022:15ba] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.252319] pci 0000:72:00.4: BAR 0 [mem 0xdd400000-0xdd4fffff 64bit]
[    1.252330] pci 0000:72:00.4: enabling Extended Tags
[    1.252374] pci 0000:72:00.4: PME# supported from D0 D3hot D3cold
[    1.252523] pci 0000:72:00.6: [1022:15e3] type 00 class 0x040300 PCIe E=
ndpoint
[    1.252551] pci 0000:72:00.6: BAR 0 [mem 0xdd780000-0xdd787fff]
[    1.252562] pci 0000:72:00.6: enabling Extended Tags
[    1.252604] pci 0000:72:00.6: PME# supported from D0 D3hot D3cold
[    1.252781] pci 0000:00:08.1: PCI bridge to [bus 72]
[    1.252852] pci 0000:73:00.0: [1022:14ec] type 00 class 0x130000 PCIe E=
ndpoint
[    1.252886] pci 0000:73:00.0: enabling Extended Tags
[    1.252940] pci 0000:73:00.0: PME# supported from D3hot D3cold
[    1.253069] pci 0000:73:00.1: [1022:1502] type 00 class 0x118000 PCIe E=
ndpoint
[    1.253104] pci 0000:73:00.1: BAR 0 [mem 0xdda00000-0xdda7ffff]
[    1.253109] pci 0000:73:00.1: BAR 1 [mem 0xddac0000-0xddac1fff]
[    1.253113] pci 0000:73:00.1: BAR 2 [mem 0xf810000000-0xf81003ffff 64bi=
t pref]
[    1.253117] pci 0000:73:00.1: BAR 4 [mem 0xdda80000-0xddabffff]
[    1.253126] pci 0000:73:00.1: enabling Extended Tags
[    1.253307] pci 0000:00:08.2: PCI bridge to [bus 73]
[    1.253413] pci 0000:74:00.0: [1022:14ec] type 00 class 0x130000 PCIe E=
ndpoint
[    1.253448] pci 0000:74:00.0: enabling Extended Tags
[    1.253606] pci 0000:74:00.3: [1022:15c0] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.253635] pci 0000:74:00.3: BAR 0 [mem 0xdd900000-0xdd9fffff 64bit]
[    1.253646] pci 0000:74:00.3: enabling Extended Tags
[    1.253691] pci 0000:74:00.3: PME# supported from D0 D3hot D3cold
[    1.253839] pci 0000:74:00.4: [1022:15c1] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.253868] pci 0000:74:00.4: BAR 0 [mem 0xdd800000-0xdd8fffff 64bit]
[    1.253879] pci 0000:74:00.4: enabling Extended Tags
[    1.253923] pci 0000:74:00.4: PME# supported from D0 D3hot D3cold
[    1.254084] pci 0000:00:08.3: PCI bridge to [bus 74]
[    1.254233] pci_bus 0000:00: on NUMA node 0
[    1.263660] pci 0000:03:00.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.265594] pci 0000:03:04.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.266095] pci 0000:03:05.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.266669] pci 0000:03:06.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.267243] pci 0000:03:07.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.267816] pci 0000:03:08.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.275854] ACPI: PCI: Interrupt link LNKA configured for IRQ 0
[    1.275943] ACPI: PCI: Interrupt link LNKB configured for IRQ 0
[    1.276025] ACPI: PCI: Interrupt link LNKC configured for IRQ 0
[    1.276120] ACPI: PCI: Interrupt link LNKD configured for IRQ 0
[    1.276208] ACPI: PCI: Interrupt link LNKE configured for IRQ 0
[    1.276283] ACPI: PCI: Interrupt link LNKF configured for IRQ 0
[    1.276359] ACPI: PCI: Interrupt link LNKG configured for IRQ 0
[    1.276434] ACPI: PCI: Interrupt link LNKH configured for IRQ 0
[    1.278728] iommu: Default domain type: Passthrough
[    1.279460] SCSI subsystem initialized
[    1.279482] libata version 3.00 loaded.
[    1.279482] ACPI: bus type USB registered
[    1.279482] usbcore: registered new interface driver usbfs
[    1.279482] usbcore: registered new interface driver hub
[    1.279482] usbcore: registered new device driver usb
[    1.319226] efivars: Registered efivars operations
[    1.319226] Advanced Linux Sound Architecture Driver Initialized.
[    1.319419] PCI: Using ACPI for IRQ routing
[    1.325403] PCI: pci_cache_line_size set to 64 bytes
[    1.325525] e820: register RAM buffer resource [mem 0x099ff000-0x0bffff=
ff]
[    1.325529] e820: register RAM buffer resource [mem 0x0a200000-0x0bffff=
ff]
[    1.325533] e820: register RAM buffer resource [mem 0x0b000000-0x0bffff=
ff]
[    1.325536] e820: register RAM buffer resource [mem 0x81568000-0x83ffff=
ff]
[    1.325540] e820: register RAM buffer resource [mem 0x82861000-0x83ffff=
ff]
[    1.325543] e820: register RAM buffer resource [mem 0x87c2c000-0x87ffff=
ff]
[    1.325546] e820: register RAM buffer resource [mem 0x988ba000-0x9bffff=
ff]
[    1.325549] e820: register RAM buffer resource [mem 0x99e84000-0x9bffff=
ff]
[    1.325552] e820: register RAM buffer resource [mem 0x99ffa000-0x9bffff=
ff]
[    1.325556] e820: register RAM buffer resource [mem 0x9a000000-0x9bffff=
ff]
[    1.325559] e820: register RAM buffer resource [mem 0xfde300000-0xfdfff=
ffff]
[    1.329210] pci 0000:72:00.0: vgaarb: setting as boot VGA device
[    1.329214] pci 0000:72:00.0: vgaarb: bridge control possible
[    1.329217] pci 0000:72:00.0: vgaarb: VGA device added: decodes=3Dio+me=
m,owns=3Dnone,locks=3Dnone
[    1.329223] vgaarb: loaded
[    1.329578] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
[    1.329585] hpet0: 3 comparators, 32-bit 14.318180 MHz counter
[    1.331639] clocksource: Switched to clocksource tsc-early
[    1.331685] acpi PNP0C01:00: Reserved [mem 0xe0000000-0xefffffff]
[    1.331685] acpi PNP0C02:00: Could not reserve [mem 0xf7500000-0xf757ff=
ff]
[    1.331685] acpi PNP0C02:01: Reserved [mem 0xfe0000000-0x105fffffff]
[    1.331685] acpi PNP0C02:02: Reserved [io  0x0a00-0x0a2f]
[    1.331685] acpi PNP0C02:02: Reserved [io  0x0a30-0x0a3f]
[    1.331685] acpi PNP0C02:02: Reserved [io  0x0a40-0x0a4f]
[    1.331685] acpi PNP0C02:02: Reserved [mem 0xfe100000-0xfe11ffff]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0010-0x001f]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0022-0x003f]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0063]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0065]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0067-0x006f]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0072-0x007f]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0080]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0084-0x0086]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0088]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x008c-0x008e]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x0090-0x009f]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x00a2-0x00bf]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x00b1]
[    1.331685] acpi PNP0C02:03: Skipped [io  0x00e0-0x00ef]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x04d0-0x04d1]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x040b]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x04d6]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0c00-0x0c01]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0c14]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0c50-0x0c51]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0c52]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0c6c]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0c6f]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0cd8-0x0cdf]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0800-0x089f]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0b00-0x0b0f]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0b20-0x0b3f]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0900-0x090f]
[    1.331685] acpi PNP0C02:03: Reserved [io  0x0910-0x091f]
[    1.331685] acpi PNP0C02:03: Reserved [mem 0xfedc0000-0xfedc0fff]
[    1.331685] acpi PNP0C02:03: Reserved [mem 0xfee00000-0xfee00fff]
[    1.331685] acpi PNP0C02:03: Reserved [mem 0xfec10000-0xfec10fff]
[    1.331685] acpi PNP0C02:03: Reserved [mem 0xfeb00000-0xfeb00fff]
[    1.331685] acpi PNP0C02:03: Reserved [mem 0xff000000-0xffffffff]
[    1.331715] pnp: PnP ACPI init
[    1.343753] pnp: PnP ACPI: found 0 devices
[    1.348426] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, =
max_idle_ns: 2085701024 ns
[    1.348526] NET: Registered PF_INET protocol family
[    1.348697] IP idents hash table entries: 262144 (order: 9, 2097152 byt=
es, linear)
[    1.350840] tcp_listen_portaddr_hash hash table entries: 32768 (order: =
7, 524288 bytes, linear)
[    1.350866] Table-perturb hash table entries: 65536 (order: 6, 262144 b=
ytes, linear)
[    1.350872] TCP established hash table entries: 524288 (order: 10, 4194=
304 bytes, linear)
[    1.351090] TCP bind hash table entries: 65536 (order: 9, 2097152 bytes=
, linear)
[    1.351160] TCP: Hash tables configured (established 524288 bind 65536)
[    1.351188] UDP hash table entries: 32768 (order: 9, 2097152 bytes, lin=
ear)
[    1.351302] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    1.351405] RPC: Registered named UNIX socket transport module.
[    1.351408] RPC: Registered udp transport module.
[    1.351411] RPC: Registered tcp transport module.
[    1.351413] RPC: Registered tcp-with-tls transport module.
[    1.351415] RPC: Registered tcp NFSv4.1 backchannel transport module.
[    1.351663] pci 0000:11:01.0: bridge window [io  0x1000-0x0fff] to [bus=
 13] add_size 1000
[    1.351669] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 13] add_size 200000 add_align 100000
[    1.351674] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 13] add_size 200000 add_align 100000
[    1.351679] pci 0000:11:02.0: bridge window [io  0x1000-0x0fff] to [bus=
 14] add_size 1000
[    1.351683] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 14] add_size 200000 add_align 100000
[    1.351689] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 14] add_size 200000 add_align 100000
[    1.351694] pci 0000:11:03.0: bridge window [io  0x1000-0x0fff] to [bus=
 15] add_size 1000
[    1.351698] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 15] add_size 200000 add_align 100000
[    1.351703] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 15] add_size 200000 add_align 100000
[    1.351708] pci 0000:10:00.0: bridge window [io  0x1000-0x0fff] to [bus=
 11-16] add_size 3000
[    1.351715] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 11-16] add_size 600000 add_align 100000
[    1.351722] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 11-16] add_size 600000 add_align 100000
[    1.351734] pci 0000:00:01.2: PCI bridge to [bus 01]
[    1.351744] pci 0000:00:01.2:   bridge window [mem 0xddb00000-0xddbffff=
f]
[    1.351772] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.351788] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.351792] pci 0000:03:02.0:   bridge window [io  0xf000-0xffff]
[    1.351798] pci 0000:03:02.0:   bridge window [mem 0xdd000000-0xdd0ffff=
f]
[    1.351808] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.351813] pci 0000:03:03.0:   bridge window [mem 0xdca00000-0xdccffff=
f]
[    1.351822] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.351833] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.351845] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.351856] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.351867] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.351878] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.351883] pci 0000:03:0c.0:   bridge window [mem 0xdcf00000-0xdcfffff=
f]
[    1.351893] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.351898] pci 0000:03:0d.0:   bridge window [mem 0xdce00000-0xdceffff=
f]
[    1.351907] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.351911] pci 0000:02:00.0:   bridge window [io  0xf000-0xffff]
[    1.351917] pci 0000:02:00.0:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.351926] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    1.351930] pci 0000:00:02.1:   bridge window [io  0xf000-0xffff]
[    1.351935] pci 0000:00:02.1:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.351966] pci 0000:10:00.0: bridge window [mem 0xc4000000-0xc45fffff]=
: assigned
[    1.351970] pci 0000:10:00.0: bridge window [mem 0xd800000000-0xd8005ff=
fff 64bit pref]: assigned
[    1.351975] pci 0000:10:00.0: bridge window [io  0xb000-0xdfff]: assign=
ed
[    1.351983] pci 0000:11:01.0: bridge window [mem 0xc4000000-0xc41fffff]=
: assigned
[    1.351987] pci 0000:11:01.0: bridge window [mem 0xd800000000-0xd8001ff=
fff 64bit pref]: assigned
[    1.351991] pci 0000:11:02.0: bridge window [mem 0xc4200000-0xc43fffff]=
: assigned
[    1.351995] pci 0000:11:02.0: bridge window [mem 0xd800200000-0xd8003ff=
fff 64bit pref]: assigned
[    1.352000] pci 0000:11:03.0: bridge window [mem 0xc4400000-0xc45fffff]=
: assigned
[    1.352003] pci 0000:11:03.0: bridge window [mem 0xd800400000-0xd8005ff=
fff 64bit pref]: assigned
[    1.352008] pci 0000:11:01.0: bridge window [io  0xb000-0xbfff]: assign=
ed
[    1.352011] pci 0000:11:02.0: bridge window [io  0xc000-0xcfff]: assign=
ed
[    1.352015] pci 0000:11:03.0: bridge window [io  0xd000-0xdfff]: assign=
ed
[    1.352020] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.352051] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.352056] pci 0000:11:01.0:   bridge window [io  0xb000-0xbfff]
[    1.352065] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xc41ffff=
f]
[    1.352072] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xd8001=
fffff 64bit pref]
[    1.352084] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.352089] pci 0000:11:02.0:   bridge window [io  0xc000-0xcfff]
[    1.352098] pci 0000:11:02.0:   bridge window [mem 0xc4200000-0xc43ffff=
f]
[    1.352106] pci 0000:11:02.0:   bridge window [mem 0xd800200000-0xd8003=
fffff 64bit pref]
[    1.352118] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.352122] pci 0000:11:03.0:   bridge window [io  0xd000-0xdfff]
[    1.352131] pci 0000:11:03.0:   bridge window [mem 0xc4400000-0xc45ffff=
f]
[    1.352139] pci 0000:11:03.0:   bridge window [mem 0xd800400000-0xd8005=
fffff 64bit pref]
[    1.352150] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.352171] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.352176] pci 0000:10:00.0:   bridge window [io  0xb000-0xdfff]
[    1.352185] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xc45ffff=
f]
[    1.352192] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xd8005=
fffff 64bit pref]
[    1.352204] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.352208] pci 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[    1.352214] pci 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[    1.352219] pci 0000:0f:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[    1.352227] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.352230] pci 0000:0f:01.0:   bridge window [io  0x8000-0xafff]
[    1.352236] pci 0000:0f:01.0:   bridge window [mem 0xac000000-0xc3fffff=
f]
[    1.352241] pci 0000:0f:01.0:   bridge window [mem 0xb800000000-0xd7fff=
fffff 64bit pref]
[    1.352249] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.352255] pci 0000:0f:02.0:   bridge window [mem 0xdc400000-0xdc7ffff=
f]
[    1.352264] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.352270] pci 0000:0f:03.0:   bridge window [mem 0xdc000000-0xdc3ffff=
f]
[    1.352278] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.352282] pci 0000:0e:00.0:   bridge window [io  0x8000-0xdfff]
[    1.352288] pci 0000:0e:00.0:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.352293] pci 0000:0e:00.0:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.352301] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    1.352304] pci 0000:00:02.2:   bridge window [io  0x8000-0xdfff]
[    1.352309] pci 0000:00:02.2:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.352314] pci 0000:00:02.2:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.352341] pci 0000:00:08.1: PCI bridge to [bus 72]
[    1.352344] pci 0000:00:08.1:   bridge window [io  0xe000-0xefff]
[    1.352350] pci 0000:00:08.1:   bridge window [mem 0xdd200000-0xdd7ffff=
f]
[    1.352354] pci 0000:00:08.1:   bridge window [mem 0xf800000000-0xf80ff=
fffff 64bit pref]
[    1.352360] pci 0000:00:08.2: PCI bridge to [bus 73]
[    1.352365] pci 0000:00:08.2:   bridge window [mem 0xdda00000-0xddaffff=
f]
[    1.352369] pci 0000:00:08.2:   bridge window [mem 0xf810000000-0xf8100=
fffff 64bit pref]
[    1.352376] pci 0000:00:08.3: PCI bridge to [bus 74]
[    1.352380] pci 0000:00:08.3:   bridge window [mem 0xdd800000-0xdd9ffff=
f]
[    1.352387] pci_bus 0000:00: resource 4 [io  0x0000-0x03af window]
[    1.352390] pci_bus 0000:00: resource 5 [io  0x03e0-0x0cf7 window]
[    1.352394] pci_bus 0000:00: resource 6 [io  0x03b0-0x03df window]
[    1.352397] pci_bus 0000:00: resource 7 [io  0x0d00-0xffff window]
[    1.352400] pci_bus 0000:00: resource 8 [mem 0x000a0000-0x000dffff wind=
ow]
[    1.352404] pci_bus 0000:00: resource 9 [mem 0xf2000000-0xf6ffffff wind=
ow]
[    1.352407] pci_bus 0000:00: resource 10 [mem 0xf0000000-0xf1ffffff win=
dow]
[    1.352411] pci_bus 0000:00: resource 11 [mem 0xa0000000-0xdfffffff win=
dow]
[    1.352414] pci_bus 0000:00: resource 12 [mem 0x1060000000-0xfcffffffff=
 window]
[    1.352418] pci_bus 0000:01: resource 1 [mem 0xddb00000-0xddbfffff]
[    1.352421] pci_bus 0000:02: resource 0 [io  0xf000-0xffff]
[    1.352424] pci_bus 0000:02: resource 1 [mem 0xdca00000-0xdd0fffff]
[    1.352427] pci_bus 0000:03: resource 0 [io  0xf000-0xffff]
[    1.352430] pci_bus 0000:03: resource 1 [mem 0xdca00000-0xdd0fffff]
[    1.352434] pci_bus 0000:05: resource 0 [io  0xf000-0xffff]
[    1.352437] pci_bus 0000:05: resource 1 [mem 0xdd000000-0xdd0fffff]
[    1.352440] pci_bus 0000:06: resource 1 [mem 0xdca00000-0xdccfffff]
[    1.352443] pci_bus 0000:0c: resource 1 [mem 0xdcf00000-0xdcffffff]
[    1.352447] pci_bus 0000:0d: resource 1 [mem 0xdce00000-0xdcefffff]
[    1.352450] pci_bus 0000:0e: resource 0 [io  0x8000-0xdfff]
[    1.352453] pci_bus 0000:0e: resource 1 [mem 0xac000000-0xdc7fffff]
[    1.352456] pci_bus 0000:0e: resource 2 [mem 0xb800000000-0xf7ffffffff =
64bit pref]
[    1.352460] pci_bus 0000:0f: resource 0 [io  0x8000-0xdfff]
[    1.352463] pci_bus 0000:0f: resource 1 [mem 0xac000000-0xdc7fffff]
[    1.352466] pci_bus 0000:0f: resource 2 [mem 0xb800000000-0xf7ffffffff =
64bit pref]
[    1.352470] pci_bus 0000:10: resource 0 [io  0xb000-0xdfff]
[    1.352473] pci_bus 0000:10: resource 1 [mem 0xc4000000-0xdbffffff]
[    1.352476] pci_bus 0000:10: resource 2 [mem 0xd800000000-0xf7ffffffff =
64bit pref]
[    1.352479] pci_bus 0000:11: resource 0 [io  0xb000-0xdfff]
[    1.352482] pci_bus 0000:11: resource 1 [mem 0xc4000000-0xc45fffff]
[    1.352486] pci_bus 0000:11: resource 2 [mem 0xd800000000-0xd8005fffff =
64bit pref]
[    1.352489] pci_bus 0000:13: resource 0 [io  0xb000-0xbfff]
[    1.352492] pci_bus 0000:13: resource 1 [mem 0xc4000000-0xc41fffff]
[    1.352495] pci_bus 0000:13: resource 2 [mem 0xd800000000-0xd8001fffff =
64bit pref]
[    1.352499] pci_bus 0000:14: resource 0 [io  0xc000-0xcfff]
[    1.352502] pci_bus 0000:14: resource 1 [mem 0xc4200000-0xc43fffff]
[    1.352505] pci_bus 0000:14: resource 2 [mem 0xd800200000-0xd8003fffff =
64bit pref]
[    1.352509] pci_bus 0000:15: resource 0 [io  0xd000-0xdfff]
[    1.352512] pci_bus 0000:15: resource 1 [mem 0xc4400000-0xc45fffff]
[    1.352515] pci_bus 0000:15: resource 2 [mem 0xd800400000-0xd8005fffff =
64bit pref]
[    1.352519] pci_bus 0000:40: resource 0 [io  0x8000-0xafff]
[    1.352522] pci_bus 0000:40: resource 1 [mem 0xac000000-0xc3ffffff]
[    1.352525] pci_bus 0000:40: resource 2 [mem 0xb800000000-0xd7ffffffff =
64bit pref]
[    1.352529] pci_bus 0000:70: resource 1 [mem 0xdc400000-0xdc7fffff]
[    1.352532] pci_bus 0000:71: resource 1 [mem 0xdc000000-0xdc3fffff]
[    1.352535] pci_bus 0000:72: resource 0 [io  0xe000-0xefff]
[    1.352538] pci_bus 0000:72: resource 1 [mem 0xdd200000-0xdd7fffff]
[    1.352541] pci_bus 0000:72: resource 2 [mem 0xf800000000-0xf80fffffff =
64bit pref]
[    1.352545] pci_bus 0000:73: resource 1 [mem 0xdda00000-0xddafffff]
[    1.352548] pci_bus 0000:73: resource 2 [mem 0xf810000000-0xf8100fffff =
64bit pref]
[    1.352552] pci_bus 0000:74: resource 1 [mem 0xdd800000-0xdd9fffff]
[    1.352740] pci 0000:00:00.0: enhanced atomics disabled
[    1.353148] pci 0000:72:00.1: D0 power state depends on 0000:72:00.0
[    1.353658] PCI: CLS 64 bytes, default 64
[    1.353689] NET: Registered PF_INET6 protocol family
[    1.353845] Segment Routing with IPv6
[    1.353854] In-situ OAM (IOAM) with IPv6
[    1.353914] pci 0000:00:00.2: AMD-Vi: IOMMU performance counters suppor=
ted
[    1.354009] pci 0000:00:01.0: Adding to iommu group 0
[    1.354042] pci 0000:00:01.2: Adding to iommu group 1
[    1.354118] pci 0000:00:02.0: Adding to iommu group 2
[    1.354149] pci 0000:00:02.1: Adding to iommu group 3
[    1.354176] pci 0000:00:02.2: Adding to iommu group 4
[    1.354214] pci 0000:00:03.0: Adding to iommu group 5
[    1.354253] pci 0000:00:04.0: Adding to iommu group 6
[    1.354340] pci 0000:00:08.0: Adding to iommu group 7
[    1.354372] pci 0000:00:08.1: Adding to iommu group 8
[    1.354400] pci 0000:00:08.2: Adding to iommu group 9
[    1.354426] pci 0000:00:08.3: Adding to iommu group 10
[    1.354480] pci 0000:00:14.0: Adding to iommu group 11
[    1.354505] pci 0000:00:14.3: Adding to iommu group 11
[    1.354642] pci 0000:00:18.0: Adding to iommu group 12
[    1.354667] pci 0000:00:18.1: Adding to iommu group 12
[    1.354693] pci 0000:00:18.2: Adding to iommu group 12
[    1.354719] pci 0000:00:18.3: Adding to iommu group 12
[    1.354745] pci 0000:00:18.4: Adding to iommu group 12
[    1.354774] pci 0000:00:18.5: Adding to iommu group 12
[    1.354800] pci 0000:00:18.6: Adding to iommu group 12
[    1.354828] pci 0000:00:18.7: Adding to iommu group 12
[    1.354858] pci 0000:01:00.0: Adding to iommu group 13
[    1.354884] pci 0000:02:00.0: Adding to iommu group 14
[    1.354919] pci 0000:03:00.0: Adding to iommu group 15
[    1.354954] pci 0000:03:02.0: Adding to iommu group 16
[    1.354987] pci 0000:03:03.0: Adding to iommu group 17
[    1.355022] pci 0000:03:04.0: Adding to iommu group 18
[    1.355058] pci 0000:03:05.0: Adding to iommu group 19
[    1.355092] pci 0000:03:06.0: Adding to iommu group 20
[    1.355126] pci 0000:03:07.0: Adding to iommu group 21
[    1.355162] pci 0000:03:08.0: Adding to iommu group 22
[    1.355195] pci 0000:03:0c.0: Adding to iommu group 23
[    1.355230] pci 0000:03:0d.0: Adding to iommu group 24
[    1.355238] pci 0000:05:00.0: Adding to iommu group 16
[    1.355246] pci 0000:06:00.0: Adding to iommu group 17
[    1.355254] pci 0000:0c:00.0: Adding to iommu group 23
[    1.355262] pci 0000:0d:00.0: Adding to iommu group 24
[    1.355295] pci 0000:0e:00.0: Adding to iommu group 25
[    1.355328] pci 0000:0f:00.0: Adding to iommu group 26
[    1.355362] pci 0000:0f:01.0: Adding to iommu group 27
[    1.355397] pci 0000:0f:02.0: Adding to iommu group 28
[    1.355431] pci 0000:0f:03.0: Adding to iommu group 29
[    1.355440] pci 0000:10:00.0: Adding to iommu group 26
[    1.355462] pci 0000:11:00.0: Adding to iommu group 26
[    1.355474] pci 0000:11:01.0: Adding to iommu group 26
[    1.355486] pci 0000:11:02.0: Adding to iommu group 26
[    1.355498] pci 0000:11:03.0: Adding to iommu group 26
[    1.355510] pci 0000:11:04.0: Adding to iommu group 26
[    1.355520] pci 0000:70:00.0: Adding to iommu group 28
[    1.355528] pci 0000:71:00.0: Adding to iommu group 29
[    1.355578] pci 0000:72:00.0: Adding to iommu group 30
[    1.355606] pci 0000:72:00.1: Adding to iommu group 31
[    1.355634] pci 0000:72:00.2: Adding to iommu group 32
[    1.355661] pci 0000:72:00.3: Adding to iommu group 33
[    1.355691] pci 0000:72:00.4: Adding to iommu group 34
[    1.355718] pci 0000:72:00.6: Adding to iommu group 35
[    1.355748] pci 0000:73:00.0: Adding to iommu group 36
[    1.355778] pci 0000:73:00.1: Adding to iommu group 37
[    1.355806] pci 0000:74:00.0: Adding to iommu group 38
[    1.355833] pci 0000:74:00.3: Adding to iommu group 39
[    1.355860] pci 0000:74:00.4: Adding to iommu group 40
[    1.358404] AMD-Vi: Extended features (0x246577efa2254afa, 0x0): PPR NX=
 GT [5] IA GA PC GA_vAPIC PerfOpt
[    1.358417] AMD-Vi: Interrupt remapping enabled
[    1.740746] AMD-Vi: Virtual APIC enabled
[    1.740782] PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
[    1.740785] software IO TLB: mapped [mem 0x000000007b3eb000-0x000000007=
f3eb000] (64MB)
[    1.740819] ACPI: bus type thunderbolt registered
[    1.740971] thunderbolt 0000:71:00.0: enabling device (0000 -> 0002)
[    1.741018] thunderbolt 0000:71:00.0: IOMMU DMA protection is enabled
[    1.741023] thunderbolt 0000:71:00.0: total paths: 21
[    1.742061] thunderbolt 0000:71:00.0: allocating TX ring 0 of size 10
[    1.742154] thunderbolt 0000:71:00.0: allocating RX ring 0 of size 10
[    1.742237] thunderbolt 0000:71:00.0: control channel created
[    1.742242] thunderbolt 0000:71:00.0: using software connection manager
[    1.742442] thunderbolt 0000:71:00.0: created link from 0000:0f:00.0
[    1.742475] thunderbolt 0000:71:00.0: created link from 0000:0f:01.0
[    1.742551] thunderbolt 0000:71:00.0: NHI initialized, starting thunder=
bolt
[    1.742553] thunderbolt 0000:71:00.0: control channel starting...
[    1.742554] thunderbolt 0000:71:00.0: starting TX ring 0
[    1.742571] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[    1.742573] thunderbolt 0000:71:00.0: starting RX ring 0
[    1.742580] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[    1.742587] thunderbolt 0000:71:00.0: security level set to user
[    1.742761] thunderbolt 0000:71:00.0: current switch config:
[    1.742763] thunderbolt 0000:71:00.0:  USB4 Switch: 174c:2428 (Revision=
: 0, TB Version: 32)
[    1.742765] thunderbolt 0000:71:00.0:   Max Port Number: 11
[    1.742766] thunderbolt 0000:71:00.0:   Config:
[    1.742768] thunderbolt 0000:71:00.0:    Upstream Port Number: 5 Depth:=
 0 Route String: 0x0 Enabled: 1, PlugEventsDelay: 255ms
[    1.742770] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[    1.744593] thunderbolt 0000:71:00.0: initializing Switch at 0x0 (depth=
: 0, up port: 5)
[    1.746921] thunderbolt 0000:71:00.0: 0: credit allocation parameters:
[    1.746924] thunderbolt 0000:71:00.0: 0:  USB3: 64
[    1.746927] thunderbolt 0000:71:00.0: 0:  DP AUX: 2
[    1.746929] thunderbolt 0000:71:00.0: 0:  DP main: 0
[    1.746932] thunderbolt 0000:71:00.0: 0:  PCIe: 64
[    1.746934] thunderbolt 0000:71:00.0: 0:  DMA: 32
[    1.749214] thunderbolt 0000:71:00.0: 0: DROM version: 1
[    1.749901] thunderbolt 0000:71:00.0: 0: uid: 0x5a447f00174c872d
[    1.750744] thunderbolt 0000:71:00.0:  Port 1: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.750748] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.750751] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.750753] thunderbolt 0000:71:00.0:   NFC Credits: 0x4ae00000
[    1.750755] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.750758] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.751446] thunderbolt 0000:71:00.0:  Port 2: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.751449] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.751452] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.751454] thunderbolt 0000:71:00.0:   NFC Credits: 0x8ae00000
[    1.751456] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.751459] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.752298] thunderbolt 0000:71:00.0:  Port 3: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.752301] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.752304] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.752306] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[    1.752308] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.752311] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.752998] thunderbolt 0000:71:00.0:  Port 4: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.753001] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.753003] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.753006] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[    1.753008] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.753011] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.753166] thunderbolt 0000:71:00.0:  Port 5: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: NHI (0x2))
[    1.753169] thunderbolt 0000:71:00.0:   Max hop id (in/out): 20/27
[    1.753172] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.753174] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753177] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753179] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.753335] thunderbolt 0000:71:00.0:  Port 6: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[    1.753339] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    1.753341] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753343] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753346] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753348] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.753503] thunderbolt 0000:71:00.0:  Port 7: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[    1.753507] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    1.753509] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753512] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753514] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753516] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.753672] thunderbolt 0000:71:00.0:  Port 8: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[    1.753675] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[    1.753678] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753680] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753682] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753685] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.753840] thunderbolt 0000:71:00.0:  Port 9: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[    1.753843] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[    1.753846] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753848] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753851] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753853] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.754009] thunderbolt 0000:71:00.0:  Port 10: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[    1.754012] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[    1.754015] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.754017] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.754019] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.754022] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.754177] thunderbolt 0000:71:00.0:  Port 11: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[    1.754180] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[    1.754183] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.754185] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.754187] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.754190] thunderbolt 0000:71:00.0:   Shared buffering: no
[    1.754192] thunderbolt 0000:71:00.0: 0: running quirk_stuck_pending
[    1.754199] thunderbolt 0000:71:00.0: 0:5: pending bit does not clear, =
reading it once
[    1.756105] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[    1.756184] thunderbolt 0000:71:00.0: 0: TMU: current mode: bi-directio=
nal, HiFi
[    1.757460] thunderbolt 0000:71:00.0: 0: NVM version 200011.240521
[    1.757603] thunderbolt 0000:71:00.0: 0: TMU: mode change bi-directiona=
l, HiFi -> uni-directional, LowRes requested
[    1.757938] thunderbolt 0000:71:00.0: 0: TMU: mode set to: uni-directio=
nal, LowRes
[    1.758178] thunderbolt 0000:71:00.0: 0: resetting
[    1.759127] thunderbolt 0000:71:00.0: acking hot unplug event on 0:1
[    1.790889] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[    1.791310] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[    1.791322] thunderbolt 0000:71:00.0: 0:1: got unplug event for disconn=
ected port, ignoring
[    1.791573] RAPL PMU: API unit is 2^-32 Joules, 2 fixed counters, 16384=
0 ms ovfl timer
[    1.791581] RAPL PMU: hw unit of domain package 2^-16 Joules
[    1.791586] RAPL PMU: hw unit of domain core 2^-16 Joules
[    1.791593] LVT offset 0 assigned for vector 0x400
[    1.791745] perf: AMD IBS detected (0x00000bff)
[    1.791878] amd_uncore: 4 amd_df counters detected
[    1.791890] amd_uncore: 6 amd_l3 counters detected
[    1.791902] amd_uncore: 4 amd_umc_0 counters detected
[    1.791911] amd_uncore: 4 amd_umc_1 counters detected
[    1.791921] amd_uncore: 4 amd_umc_2 counters detected
[    1.791932] amd_uncore: 4 amd_umc_3 counters detected
[    1.792039] perf/amd_iommu: Detected AMD IOMMU #0 (2 banks, 4 counters/=
bank).
[    1.792076] kvm_amd: TSC scaling supported
[    1.792080] kvm_amd: Nested Virtualization enabled
[    1.792085] kvm_amd: Nested Paging enabled
[    1.792089] kvm_amd: LBR virtualization supported
[    1.792094] kvm_amd: AVIC enabled
[    1.792098] kvm_amd: x2AVIC enabled (max 512 vCPUs)
[    1.792102] kvm_amd: Virtual GIF supported
[    1.792105] kvm_amd: Virtual NMI enabled
[    1.796575] mce: Machine check injector initialized
[    1.798268] Initialise system trusted keyrings
[    1.798312] workingset: timestamp_bits=3D46 (anon: 41) max_order=3D24 b=
ucket_order=3D0 (anon: 0)
[    1.798408] squashfs: version 4.0 (2009/01/31) Phillip Lougher
[    1.798448] Key type nfs_keyring registered
[    1.798506] NFS: Registering the id_resolver key type
[    1.798510] Key type id_resolver registered
[    1.798512] Key type id_legacy registered
[    1.798515] nfs4filelayout_init: NFSv4 File Layout Driver Registering..=
.
[    1.798519] nfs4flexfilelayout_init: NFSv4 Flexfile Layout Driver Regis=
tering...
[    1.798559] fuse: init (API version 7.47)
[    1.798676] SGI XFS with security attributes, no debug enabled
[    1.798910] cryptd: max_cpu_qlen set to 1000
[    1.803449] NET: Registered PF_ALG protocol family
[    1.803458] Key type asymmetric registered
[    1.803460] Asymmetric key parser 'x509' registered
[    1.803471] Block layer SCSI generic (bsg) driver version 0.4 loaded (m=
ajor 249)
[    1.803475] io scheduler mq-deadline registered
[    1.803478] io scheduler kyber registered
[    1.803492] io scheduler bfq registered
[    1.805050] pcieport 0000:00:01.2: PME: Signaling with IRQ 49
[    1.805316] pcieport 0000:00:02.1: PME: Signaling with IRQ 50
[    1.805570] pcieport 0000:00:02.2: PME: Signaling with IRQ 51
[    1.805830] pcieport 0000:00:08.1: PME: Signaling with IRQ 52
[    1.806127] pcieport 0000:00:08.2: PME: Signaling with IRQ 53
[    1.806372] pcieport 0000:00:08.3: PME: Signaling with IRQ 54
[    1.808976] pcieport 0000:0f:00.0: pciehp: Slot #0 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[    1.809464] pcieport 0000:0f:00.0: pciehp: Slot(0): Card not present
[    1.809476] pci_bus 0000:12: busn_res: [bus 12] is released
[    1.809791] pci_bus 0000:13: busn_res: [bus 13] is released
[    1.809858] pcieport 0000:0f:01.0: pciehp: Slot #0 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[    1.810080] pci_bus 0000:14: busn_res: [bus 14] is released
[    1.810347] pci_bus 0000:15: busn_res: [bus 15] is released
[    1.810610] pci_bus 0000:16: busn_res: [bus 16] is released
[    1.810886] pci_bus 0000:11: busn_res: [bus 11-16] is released
[    1.814368] input: Power Button as /devices/platform/PNP0C0C:00/input/i=
nput0
[    1.814397] ACPI: button: Power Button [PWRB]
[    1.814441] input: Power Button as /devices/platform/LNXPWRBN:00/input/=
input1
[    1.814484] ACPI: button: Power Button [PWRF]
[    1.814608] ACPI: video: Video Device [VGA] (multi-head: yes  rom: no  =
post: no)
[    1.814898] input: Video Bus as /devices/pci0000:00/0000:00:08.1/acpi.v=
ideo_bus.0/input/input2
[    1.814946] Monitor-Mwait will be used to enter C-1 state
[    1.818398] Estimated ratio of average max frequency by base frequency =
(times 1024): 1143
[    1.818918] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
[    1.819893] Non-volatile memory driver v1.3
[    1.820282] ACPI: bus type drm_connector registered
[    1.820316] [drm:amdgpu_atif_pci_probe_handle.isra.0] Found ATIF handle=
 \_SB_.PCI0.GP17.VGA_.ATIF
[    1.820508] [drm:amdgpu_atif_verify_interface.constprop.0] ATIF version=
 1
[    1.820513] [drm:amdgpu_atcs_pci_probe_handle.isra.0] Found ATCS handle=
 \_SB_.PCI0.GP17.VGA_.ATCS
[    1.821320] [drm:amdgpu_atcs_verify_interface.constprop.0] ATCS version=
 1
[    1.821510] [drm:amdgpu_atif_get_notification_params.constprop.0] SYSTE=
M_PARAMS: mask =3D 0x1, flags =3D 0x3
[    1.821513] [drm:amdgpu_atif_get_notification_params.constprop.0] Notif=
ication enabled, command code =3D 0x81
[    1.834035] [drm:amdgpu_acpi_enumerate_xcc.isra.0] No matching acpi dev=
ice found for AMD3000
[    1.834109] amdgpu: Virtual CRAT table created for CPU
[    1.834125] amdgpu: Topology: Add CPU node
[    1.834300] stackdepot: allocating hash table of 1048576 entries via kv=
calloc
[    1.835166] stackdepot: allocating space for 8192 stack pools via kvcal=
loc
[    1.835205] amdgpu 0000:72:00.0: enabling device (0006 -> 0007)
[    1.835287] amdgpu 0000:72:00.0: initializing kernel modesetting (IP DI=
SCOVERY 0x1002:0x15BF 0x1458:0xD000 0x06).
[    1.835310] amdgpu 0000:72:00.0: register mmio base: 0xDD700000
[    1.835313] amdgpu 0000:72:00.0: register mmio size: 524288
[    1.835485] amdgpu 0000:72:00.0: [drm:amdgpu_discovery_init] use ip dis=
covery information from memory
[    1.839171] amdgpu 0000:72:00.0: detected ip block number 0 <common_v1_=
0_0> (soc21_common)
[    1.839176] amdgpu 0000:72:00.0: detected ip block number 1 <gmc_v11_0_=
0> (gmc_v11_0)
[    1.839181] amdgpu 0000:72:00.0: detected ip block number 2 <ih_v6_0_0>=
 (ih_v6_0)
[    1.839185] amdgpu 0000:72:00.0: detected ip block number 3 <psp_v13_0_=
4> (psp)
[    1.839189] amdgpu 0000:72:00.0: detected ip block number 4 <smu_v13_0_=
0> (smu)
[    1.839192] amdgpu 0000:72:00.0: detected ip block number 5 <dce_v1_0_0=
> (dm)
[    1.839196] amdgpu 0000:72:00.0: detected ip block number 6 <gfx_v11_0_=
0> (gfx_v11_0)
[    1.839200] amdgpu 0000:72:00.0: detected ip block number 7 <sdma_v6_0_=
0> (sdma_v6_0)
[    1.839204] amdgpu 0000:72:00.0: detected ip block number 8 <vcn_v4_0_0=
> (vcn_v4_0)
[    1.839209] amdgpu 0000:72:00.0: detected ip block number 9 <jpeg_v4_0_=
0> (jpeg_v4_0)
[    1.839213] amdgpu 0000:72:00.0: detected ip block number 10 <mes_v11_0=
_0> (mes_v11_0)
[    1.839234] amdgpu 0000:72:00.0: Fetched VBIOS from VFCT
[    1.839239] amdgpu 0000:72:00.0: [drm] ATOM BIOS: 113-PHXGENERIC-001, b=
uild: 00132130, ver: 022.012.000.028.000001, 2024/12/10
[    1.840318] amdgpu 0000:72:00.0: vgaarb: deactivate vga console
[    1.840323] amdgpu 0000:72:00.0: Trusted Memory Zone (TMZ) feature enab=
led
[    1.840355] amdgpu 0000:72:00.0: vm size is 262144 GB, 4 levels, block =
size is 9-bit, fragment size is 9-bit
[    1.840379] amdgpu 0000:72:00.0: VRAM: 2048M 0x0000008000000000 - 0x000=
000807FFFFFFF (2048M used)
[    1.840384] amdgpu 0000:72:00.0: GART: 512M 0x00007FFF00000000 - 0x0000=
7FFF1FFFFFFF
[    1.840397] amdgpu 0000:72:00.0: [drm] Detected VRAM RAM=3D2048M, BAR=
=3D2048M
[    1.840401] amdgpu 0000:72:00.0: [drm] RAM width 64bits DDR5
[    1.840631] amdgpu 0000:72:00.0:  2048M of VRAM memory ready
[    1.840635] amdgpu 0000:72:00.0:  30929M of GTT memory ready.
[    1.840677] amdgpu 0000:72:00.0: [drm] GART: num cpu pages 131072, num =
gpu pages 131072
[    1.841150] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[    1.841721] amdgpu 0000:72:00.0: [drm] Loading DMUB firmware via PSP: v=
ersion=3D0x08006500
[    1.842144] amdgpu 0000:72:00.0: [VCN instance 0] Found VCN firmware Ve=
rsion ENC: 1.24 DEC: 9 VEP: 0 Revision: 55
[    1.842273] amdgpu 0000:72:00.0: MES: vmid_uq_mask_mmhub 0x0000ff00, vm=
id_uq_mask_gfxhub 0x0000ff00
[    1.842278] amdgpu 0000:72:00.0: MES: gfx_hqd_mask 0x00000002, compute_=
hqd_mask 0x0000000c, sdma_hqd_mask 0x000000fc
[    1.867912] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[    2.250859] clocksource: Watchdog remote CPU 3 read timed out
[    2.599048] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[    2.607353] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[    2.607361] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[    2.607722] amdgpu 0000:72:00.0: smu driver if version =3D 0x00000008, =
smu fw if version =3D 0x00000008, smu fw program =3D 0, smu fw version =3D=
 0x004c7500 (76.117.0)
[    2.634476] amdgpu 0000:72:00.0: SMU is initialized successfully!
[    2.634482] [drm:amdgpu_dm_irq_init] DM_IRQ
[    2.634514] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] Seamless boot req=
uested
[    2.634672] [drm:dal_firmware_parser_init_cmd_tbl] Don't enable_disp_po=
wer_gating enable_crtc for v0
[    2.635476] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 number of connectors: 5
[    2.635482] [drm:create_links] DC: create_links: connectors_num: physic=
al:5, virtual:1
[    2.635484] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 0, link_index: 0
[    2.635488] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 12
[    2.635493] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.635497] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 0
[    2.635501] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.635525] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.635528] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 0
[    2.635531] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.635534] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 0
[    2.635537] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.635539] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[0] descr=
iption: signal: HDMI: TYPE A
[    2.635543] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.635545] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.635548] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 3
[    2.635550] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.635553] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 0
[    2.635562] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.635565] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 2, link_index: 1
[    2.635568] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 12
[    2.635571] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.635575] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 2
[    2.635578] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.635586] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.635588] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 2
[    2.635591] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.635594] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 0
[    2.635596] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.635599] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[2] descr=
iption: signal: HDMI: TYPE A
[    2.635601] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.635604] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.635606] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 4
[    2.635609] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.635611] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 0
[    2.635620] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.635623] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 3, link_index: 2
[    2.635626] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 19
[    2.635629] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.635632] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 3
[    2.635634] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.635642] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.635644] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 3
[    2.635647] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.635650] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 1
[    2.635652] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.635655] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[3] descr=
iption: signal: Display Port
[    2.635657] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.635660] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.635662] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 1
[    2.635665] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.635667] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 2
[    2.635677] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.635679] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 4, link_index: 3
[    2.635682] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 19
[    2.635685] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.635687] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 4
[    2.635690] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.635698] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.635700] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 4
[    2.635703] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.635705] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 1
[    2.635708] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.635710] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[4] descr=
iption: signal: Display Port
[    2.635713] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.635715] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.635718] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 2
[    2.635720] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.635723] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 2
[    2.635732] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.635735] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 end
[    2.635738] amdgpu 0000:72:00.0: [drm:link_create] Connector[0] descrip=
tion:signal 32
[    2.635741] amdgpu 0000:72:00.0: [drm:link_create] Connector[1] descrip=
tion:signal 32
[    2.635745] amdgpu 0000:72:00.0: [drm:link_create] Connector[2] descrip=
tion:signal 32
[    2.635748] amdgpu 0000:72:00.0: [drm:link_create] Connector[3] descrip=
tion:signal 32
[    2.635802] amdgpu 0000:72:00.0: [drm:dc_create] Display Core initializ=
ed
[    2.635805] amdgpu 0000:72:00.0: [drm] Display Core v3.2.401 initialize=
d on DCN 3.1.4
[    2.635810] amdgpu 0000:72:00.0: [drm] DP-HDMI FRL PCON supported
[    2.638276] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[    2.639198] amdgpu 0000:72:00.0: [drm:dc_disable_dangling_timing_genera=
tors] dc_disable_dangling_timing_generators: powering down dangling hw blo=
cks to allow idle
[    2.639203] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[    2.639210] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[    2.639215] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[    2.639221] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    2.642437] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 1ms in optc314_disable_crtc line:141
[    2.667424] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] freesync_module i=
nit done 00000000dbc30349.
[    2.667515] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] hdcp_workqueue in=
it done 000000007f702695.
[    2.667654] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] dc_enable_dmub_ou=
tbox: dmub outbox notifications enabled
[    2.668227] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000004ed94785 for: dal_src=3D96, irq context=3D0
[    2.668363] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668367] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668370] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[    2.668375] amdgpu 0000:72:00.0: [drm] HDMI-A-1: PSR support 0, DC PSR =
ver -1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668424] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668427] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668429] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[    2.668432] amdgpu 0000:72:00.0: [drm] HDMI-A-2: PSR support 0, DC PSR =
ver -1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668480] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668483] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668485] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[    2.668488] amdgpu 0000:72:00.0: [drm] DP-1: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668531] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668534] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668537] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: dc_sink didn't change.
[    2.668540] amdgpu 0000:72:00.0: [drm] DP-2: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668598] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668614] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668618] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668620] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668623] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[    2.668626] amdgpu 0000:72:00.0: [drm] DP-3: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668682] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668697] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668700] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668702] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668705] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[    2.668708] amdgpu 0000:72:00.0: [drm] DP-4: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668765] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668780] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668783] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668786] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668788] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[    2.668791] amdgpu 0000:72:00.0: [drm] DP-5: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668849] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668864] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.668867] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.668870] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.668873] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[    2.668875] amdgpu 0000:72:00.0: [drm] DP-6: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.668886] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668890] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668893] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668896] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668899] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668901] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668904] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668907] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668910] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.668914] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000e4d0855d for: dal_src=3D84, irq context=3D1
[    2.668917] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000cc9943d6 for: dal_src=3D85, irq context=3D1
[    2.668919] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000381413b5 for: dal_src=3D86, irq context=3D1
[    2.668922] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000004ced46f2 for: dal_src=3D87, irq context=3D1
[    2.668924] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000ff10251a for: dal_src=3D72, irq context=3D1
[    2.668927] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000c4b3d0e9 for: dal_src=3D73, irq context=3D1
[    2.668930] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000302c6ded for: dal_src=3D74, irq context=3D1
[    2.668932] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000002d808dae for: dal_src=3D75, irq context=3D1
[    2.668935] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000075bfe72f for: dal_src=3D1, irq context=3D0
[    2.668937] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000007a620f30 for: dal_src=3D3, irq context=3D0
[    2.668940] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000093319c3a for: dal_src=3D4, irq context=3D0
[    2.668942] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000005223fdd7 for: dal_src=3D10, irq context=3D0
[    2.668945] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000a8913043 for: dal_src=3D5, irq context=3D0
[    2.668947] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000012b7391f for: dal_src=3D11, irq context=3D0
[    2.668950] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] amdgpu: No eDP de=
tected, skip initializing power module
[    2.669072] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] KMS initialized.
[    2.677137] kfd kfd: Allocated 3969056 bytes on gart
[    2.677156] kfd kfd: Total number of KFD nodes to be created: 1
[    2.677395] amdgpu: Virtual CRAT table created for GPU
[    2.677566] amdgpu: Topology: Add GPU node [0x1002:0x15bf]
[    2.677570] kfd kfd: added device 1002:15bf
[    2.677583] amdgpu 0000:72:00.0: SE 1, SH per SE 2, CU per SH 6, active=
_cu_number 12
[    2.677590] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[    2.677594] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[    2.677597] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[    2.677601] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[    2.677604] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[    2.677608] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[    2.677612] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[    2.677616] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[    2.677620] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[    2.677623] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[    2.677627] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[    2.677630] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[    2.677634] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[    2.677637] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[    2.678658] amdgpu 0000:72:00.0: [drm:amdgpu_device_init] Failed to par=
se UMA carveout info from VBIOS: -19
[    2.678782] amdgpu 0000:72:00.0: Runtime PM not available
[    2.678975] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:431:HDMI-A-1] adding connector to sysfs
[    2.679011] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:431:HDMI-A-1] generating connector hotplug event
[    2.679017] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:441:HDMI-A-2] adding connector to sysfs
[    2.679051] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:441:HDMI-A-2] generating connector hotplug event
[    2.679057] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:448:DP-1] adding connector to sysfs
[    2.679152] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:448:DP-1] generating connector hotplug event
[    2.679157] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:456:DP-2] adding connector to sysfs
[    2.679249] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[    2.679254] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:463:DP-3] adding connector to sysfs
[    2.679343] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:463:DP-3] generating connector hotplug event
[    2.679349] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:470:DP-4] adding connector to sysfs
[    2.679434] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:470:DP-4] generating connector hotplug event
[    2.679439] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:477:DP-5] adding connector to sysfs
[    2.679527] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:477:DP-5] generating connector hotplug event
[    2.679533] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:484:DP-6] adding connector to sysfs
[    2.679622] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:484:DP-6] generating connector hotplug event
[    2.679628] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:491:Writeback-1] adding connector to sysfs
[    2.679655] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:491:Writeback-1] generating connector hotplug event
[    2.679661] amdgpu 0000:72:00.0: [drm] Registered 4 planes with drm pan=
ic
[    2.679679] [drm] Initialized amdgpu 3.65.0 for 0000:72:00.0 on minor 0
[    2.681916] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[    2.681921] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[    2.681926] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] status updated from unknown to disconnect=
ed
[    2.681929] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[    2.681933] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[    2.681936] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] status updated from unknown to disconnect=
ed
[    2.681939] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[    2.681942] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[    2.681945] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] status updated from unknown to disconnected
[    2.681948] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[    2.681951] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[    2.681954] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from unknown to disconnected
[    2.681958] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] disconnected
[    2.681962] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[    2.681965] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] status updated from unknown to disconnected
[    2.681970] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[    2.681973] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[    2.681975] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] status updated from unknown to disconnected
[    2.681978] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[    2.681981] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[    2.681984] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] status updated from unknown to disconnected
[    2.681987] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[    2.681990] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[    2.681993] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] status updated from unknown to disconnected
[    2.681996] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[    2.681999] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] No conn=
ectors reported connected with modes
[    2.682001] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[    2.682003] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[    2.682005] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[    2.682008] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? no
[    2.682010] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[    2.682012] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[    2.682014] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[    2.682016] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[    2.682020] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[    2.682023] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 16384x16384 config
[    2.682027] amdgpu 0000:72:00.0: [drm:__drm_fb_helper_initial_config_an=
d_unlock] test CRTC 0 primary plane
[    2.682031] amdgpu 0000:72:00.0: [drm] Cannot find any crtc or sizes
[    2.682053] [drm] pre_validate_dsc:1825 MST_DSC dsc precompute is not n=
eeded
[    2.682060] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682062] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682064] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682066] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682067] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682069] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682071] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682072] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682074] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.682076] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.686551] brd: module loaded
[    2.688147] loop: module loaded
[    2.688351] Loading iSCSI transport class v2.0-870.
[    2.688988] st: Version 20160209, fixed bufsize 32768, s/g segs 256
[    2.689018] SCSI Media Changer driver v0.25=20
[    2.689035] Key type psk registered
[    2.689381] nvme 0000:01:00.0: platform quirk: setting simple suspend
[    2.689496] nvme nvme0: pci function 0000:01:00.0
[    2.689712] ahci 0000:0d:00.0: SSS flag set, parallel bus scan disabled
[    2.689776] ahci 0000:0d:00.0: AHCI vers 0001.0301, 32 command slots, 6=
 Gbps, SATA mode
[    2.689781] ahci 0000:0d:00.0: 4/6 ports implemented (port mask 0xf)
[    2.689785] ahci 0000:0d:00.0: flags: 64bit ncq sntf stag pm led clo on=
ly pmp pio slum part sxs deso sadm sds apst=20
[    2.690492] scsi host0: ahci
[    2.690643] scsi host1: ahci
[    2.690771] scsi host2: ahci
[    2.690905] scsi host3: ahci
[    2.691031] scsi host4: ahci
[    2.691154] scsi host5: ahci
[    2.691220] ata1: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce801=
00 irq 68 lpm-pol 1 ext
[    2.691226] ata2: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce801=
80 irq 68 lpm-pol 1 ext
[    2.691231] ata3: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce802=
00 irq 68 lpm-pol 1 ext
[    2.691236] ata4: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce802=
80 irq 68 lpm-pol 1 ext
[    2.691240] ata5: DUMMY
[    2.691242] ata6: DUMMY
[    2.701751] nvme nvme0: D3 entry latency set to 10 seconds
[    2.702756] nvme nvme0: passthrough uses implicit buffer lengths
[    2.707866] nvme nvme0: 16/0/0 default/read/poll queues
[    2.711514]  nvme0n1: p1 p2
[    2.712692] r8169 0000:05:00.0 eth0: RTL8125D, 10:ff:e0:67:3d:cd, XID 6=
88, IRQ 86 (1 total)
[    2.712699] r8169 0000:05:00.0 eth0: jumbo features [frames: 16362 byte=
s, tx checksumming: ko]
[    2.712822] xhci_hcd 0000:0c:00.0: xHCI Host Controller
[    2.712828] xhci_hcd 0000:0c:00.0: new USB bus registered, assigned bus=
 number 1
[    2.768915] xhci_hcd 0000:0c:00.0: hcc params 0x0200ef81 hci version 0x=
110 quirks 0x0000000000000010
[    2.769633] xhci_hcd 0000:0c:00.0: xHCI Host Controller
[    2.769638] xhci_hcd 0000:0c:00.0: new USB bus registered, assigned bus=
 number 2
[    2.769643] xhci_hcd 0000:0c:00.0: Host supports USB 3.2 Enhanced Super=
Speed
[    2.769885] usb usb1: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.769919] usb usb1: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.769923] usb usb1: Product: xHCI Host Controller
[    2.769926] usb usb1: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.769930] usb usb1: SerialNumber: 0000:0c:00.0
[    2.770084] hub 1-0:1.0: USB hub found
[    2.770112] hub 1-0:1.0: 12 ports detected
[    2.782239] usb usb2: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.782244] usb usb2: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.782274] usb usb2: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.782278] usb usb2: Product: xHCI Host Controller
[    2.782281] usb usb2: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.782285] usb usb2: SerialNumber: 0000:0c:00.0
[    2.782389] hub 2-0:1.0: USB hub found
[    2.782406] hub 2-0:1.0: 5 ports detected
[    2.787544] xhci_hcd 0000:70:00.0: xHCI Host Controller
[    2.787551] xhci_hcd 0000:70:00.0: new USB bus registered, assigned bus=
 number 3
[    2.790229] xhci_hcd 0000:70:00.0: hcc params 0x0200ef81 hci version 0x=
120 quirks 0x0000000200000010
[    2.791590] xhci_hcd 0000:70:00.0: xHCI Host Controller
[    2.791595] xhci_hcd 0000:70:00.0: new USB bus registered, assigned bus=
 number 4
[    2.791600] xhci_hcd 0000:70:00.0: Host supports USB 3.2 Enhanced Super=
Speed
[    2.791627] usb usb3: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.791658] usb usb3: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.791662] usb usb3: Product: xHCI Host Controller
[    2.791665] usb usb3: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.791668] usb usb3: SerialNumber: 0000:70:00.0
[    2.791782] hub 3-0:1.0: USB hub found
[    2.791802] hub 3-0:1.0: 2 ports detected
[    2.794157] usb usb4: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.794161] usb usb4: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.794192] usb usb4: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.794195] usb usb4: Product: xHCI Host Controller
[    2.794198] usb usb4: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.794202] usb usb4: SerialNumber: 0000:70:00.0
[    2.794305] hub 4-0:1.0: USB hub found
[    2.794319] hub 4-0:1.0: 2 ports detected
[    2.796878] xhci_hcd 0000:72:00.3: xHCI Host Controller
[    2.796884] xhci_hcd 0000:72:00.3: new USB bus registered, assigned bus=
 number 5
[    2.797261] xhci_hcd 0000:72:00.3: hcc params 0x0128ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.797776] xhci_hcd 0000:72:00.3: xHCI Host Controller
[    2.797781] xhci_hcd 0000:72:00.3: new USB bus registered, assigned bus=
 number 6
[    2.797785] xhci_hcd 0000:72:00.3: Host supports USB 3.1 Enhanced Super=
Speed
[    2.797801] usb usb5: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.797832] usb usb5: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.797836] usb usb5: Product: xHCI Host Controller
[    2.797840] usb usb5: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.797843] usb usb5: SerialNumber: 0000:72:00.3
[    2.797955] hub 5-0:1.0: USB hub found
[    2.797973] hub 5-0:1.0: 2 ports detected
[    2.800158] usb usb6: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.800162] usb usb6: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.800192] usb usb6: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.800196] usb usb6: Product: xHCI Host Controller
[    2.800199] usb usb6: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.800202] usb usb6: SerialNumber: 0000:72:00.3
[    2.800309] hub 6-0:1.0: USB hub found
[    2.800332] hub 6-0:1.0: 2 ports detected
[    2.802813] xhci_hcd 0000:72:00.4: xHCI Host Controller
[    2.802820] xhci_hcd 0000:72:00.4: new USB bus registered, assigned bus=
 number 7
[    2.803166] xhci_hcd 0000:72:00.4: USB0 root hub has no ports
[    2.803177] xhci_hcd 0000:72:00.4: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.803397] usb usb7: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.803430] usb usb7: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.803434] usb usb7: Product: xHCI Host Controller
[    2.803437] usb usb7: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.803440] usb usb7: SerialNumber: 0000:72:00.4
[    2.803546] hub 7-0:1.0: USB hub found
[    2.803564] hub 7-0:1.0: 1 port detected
[    2.805235] xhci_hcd 0000:74:00.3: xHCI Host Controller
[    2.805242] xhci_hcd 0000:74:00.3: new USB bus registered, assigned bus=
 number 8
[    2.805599] xhci_hcd 0000:74:00.3: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.806148] xhci_hcd 0000:74:00.3: xHCI Host Controller
[    2.806153] xhci_hcd 0000:74:00.3: new USB bus registered, assigned bus=
 number 9
[    2.806158] xhci_hcd 0000:74:00.3: Host supports USB 3.1 Enhanced Super=
Speed
[    2.806174] usb usb8: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.806205] usb usb8: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.806209] usb usb8: Product: xHCI Host Controller
[    2.806212] usb usb8: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.806215] usb usb8: SerialNumber: 0000:74:00.3
[    2.806323] hub 8-0:1.0: USB hub found
[    2.806341] hub 8-0:1.0: 1 port detected
[    2.807465] usb usb9: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.807470] usb usb9: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.807500] usb usb9: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.807504] usb usb9: Product: xHCI Host Controller
[    2.807506] usb usb9: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.807510] usb usb9: SerialNumber: 0000:74:00.3
[    2.807613] hub 9-0:1.0: USB hub found
[    2.807631] hub 9-0:1.0: 1 port detected
[    2.809130] xhci_hcd 0000:74:00.4: xHCI Host Controller
[    2.809137] xhci_hcd 0000:74:00.4: new USB bus registered, assigned bus=
 number 10
[    2.809496] xhci_hcd 0000:74:00.4: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.810037] xhci_hcd 0000:74:00.4: xHCI Host Controller
[    2.810042] xhci_hcd 0000:74:00.4: new USB bus registered, assigned bus=
 number 11
[    2.810046] xhci_hcd 0000:74:00.4: Host supports USB 3.1 Enhanced Super=
Speed
[    2.810062] usb usb10: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.810093] usb usb10: New USB device strings: Mfr=3D3, Product=3D2, Se=
rialNumber=3D1
[    2.810097] usb usb10: Product: xHCI Host Controller
[    2.810100] usb usb10: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.810103] usb usb10: SerialNumber: 0000:74:00.4
[    2.810210] hub 10-0:1.0: USB hub found
[    2.810233] hub 10-0:1.0: 1 port detected
[    2.810736] tsc: Refined TSC clocksource calibration: 4199.962 MHz
[    2.810744] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x3c=
8a3d8866e, max_idle_ns: 440795249039 ns
[    2.811114] clocksource: Switched to clocksource tsc
[    2.811707] usb usb11: We don't know the algorithms for LPM for this ho=
st, disabling LPM.
[    2.811712] usb usb11: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.811742] usb usb11: New USB device strings: Mfr=3D3, Product=3D2, Se=
rialNumber=3D1
[    2.811746] usb usb11: Product: xHCI Host Controller
[    2.811749] usb usb11: Manufacturer: Linux 7.4.0-rc2-x86_64+ xhci-hcd
[    2.811752] usb usb11: SerialNumber: 0000:74:00.4
[    2.811860] hub 11-0:1.0: USB hub found
[    2.811878] hub 11-0:1.0: 1 port detected
[    2.813357] usbcore: registered new interface driver usb-storage
[    2.813425] i8042: PNP: No PS/2 controller found.
[    2.813489] mousedev: PS/2 mouse device common for all mice
[    2.813776] rtc_cmos PNP0B00:00: RTC can wake from S4
[    2.814078] rtc_cmos PNP0B00:00: registered as rtc0
[    2.814116] rtc_cmos PNP0B00:00: setting system clock to 2026-12-04T09:=
20:26 UTC (1796376026)
[    2.814160] rtc_cmos PNP0B00:00: alarms up to one month, y3k, 114 bytes=
 nvram
[    2.814180] i2c_dev: i2c /dev entries driver
[    2.814651] ir_imon_decoder: IR iMON protocol handler initialized
[    2.814655] IR JVC protocol handler initialized
[    2.814657] IR MCE Keyboard/mouse protocol handler initialized
[    2.814660] IR NEC protocol handler initialized
[    2.814662] IR RC5(x/sz) protocol handler initialized
[    2.814665] IR RC6 protocol handler initialized
[    2.814667] IR RCMM protocol handler initialized
[    2.814669] IR SANYO protocol handler initialized
[    2.814672] IR Sharp protocol handler initialized
[    2.814674] IR Sony protocol handler initialized
[    2.814676] IR XMP protocol handler initialized
[    2.814685] device-mapper: uevent: version 1.0.3
[    2.814732] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised=
: dm-devel@lists.linux.dev
[    2.816663] ccp 0000:72:00.2: enabling device (0000 -> 0002)
[    2.818104] ccp 0000:72:00.2: tee enabled
[    2.818480] ccp 0000:72:00.2: psp enabled
[    2.818509] ccp_crypto: Cannot load: there are no available CCPs
[    2.818521] hid: raw HID events driver (C) Jiri Kosina
[    2.818621] usbcore: registered new interface driver usbhid
[    2.818624] usbhid: USB HID core driver
[    2.818776] usbcore: registered new interface driver snd-usb-audio
[    2.819569] IPVS: Registered protocols ()
[    2.819574] IPVS: Connection hash table configured (size=3D4096, memory=
=3D32Kbytes)
[    2.819604] IPVS: ipvs loaded.
[    2.819720] NET: Registered PF_PACKET protocol family
[    2.819735] 8021q: 802.1Q VLAN Support v1.8
[    2.819745] Key type dns_resolver registered
[    2.822447] x86/amd: Previous system reset reason [0x00080800]: softwar=
e wrote 0x6 to reset control register 0xCF9
[    2.822463] AGESA: AGESA!V9 ComboAm5PI 1.3.0.1e
[    2.822477] microcode: Current revision: 0x0a70520a
[    2.822887] IPI shorthand broadcast: enabled
[    2.836947] sched_clock: Marking stable (2830525329, 714647)->(28469800=
14, -15740038)
[    2.837557] registered taskstats version 1
[    2.837667] Loading compiled-in X.509 certificates
[    2.841285] cfg80211: Loading compiled-in X.509 certificates for regula=
tory database
[    2.843434] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[    2.843578] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db=
18c600'
[    3.013017] ata1: SATA link down (SStatus 0 SControl 300)
[    3.071141] usb 5-2: new high-speed USB device number 2 using xhci_hcd
[    3.081019] usb 7-1: new high-speed USB device number 2 using xhci_hcd
[    3.131117] usb 1-6: new full-speed USB device number 2 using xhci_hcd
[    3.227167] usb 5-2: New USB device found: idVendor=3D0bda, idProduct=
=3D5411, bcdDevice=3D1.16
[    3.231909] usb 7-1: New USB device found: idVendor=3D05e3, idProduct=
=3D0608, bcdDevice=3D60.70
[    3.235954] usb 5-2: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.235954] usb 7-1: New USB device strings: Mfr=3D0, Product=3D1, Seri=
alNumber=3D0
[    3.235961] usb 5-2: Product: USB2.1 Hub
[    3.235968] usb 7-1: Product: USB2.0 Hub
[    3.235973] usb 5-2: Manufacturer: Generic
[    3.280206] hub 5-2:1.0: USB hub found
[    3.282040] hub 5-2:1.0: 4 ports detected
[    3.285307] hub 7-1:1.0: USB hub found
[    3.286171] hub 7-1:1.0: 4 ports detected
[    3.352189] usb 6-2: new SuperSpeed USB device number 2 using xhci_hcd
[    3.378662] usb 6-2: New USB device found: idVendor=3D0bda, idProduct=
=3D0411, bcdDevice=3D1.16
[    3.386076] usb 6-2: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.386089] usb 6-2: Product: USB3.2 Hub
[    3.386094] usb 6-2: Manufacturer: Generic
[    3.407930] hub 6-2:1.0: USB hub found
[    3.409515] hub 6-2:1.0: 4 ports detected
[    3.500768] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[    3.507274] ata2.00: ATA-8: ST2000LM003 HN-M201RAD, 2BC10001, max UDMA/=
133
[    3.507741] ata2.00: 3907029168 sectors, multi 16: LBA48 NCQ (depth 32)=
, AA
[    3.507752] ata2.00: Features: DIPM
[    3.514371] ata2.00: configured for UDMA/133
[    3.524723] scsi 1:0:0:0: Direct-Access     ATA      ST2000LM003 HN-M 0=
001 PQ: 0 ANSI: 5
[    3.525179] sd 1:0:0:0: [sda] 3907029168 512-byte logical blocks: (2.00=
 TB/1.82 TiB)
[    3.525187] sd 1:0:0:0: [sda] 4096-byte physical blocks
[    3.525204] sd 1:0:0:0: [sda] Write Protect is off
[    3.525210] sd 1:0:0:0: [sda] Mode Sense: 00 3a 00 00
[    3.525238] sd 1:0:0:0: [sda] Write cache: enabled, read cache: enabled=
, doesn't support DPO or FUA
[    3.525289] sd 1:0:0:0: [sda] Preferred minimum I/O size 4096 bytes
[    3.591023] usb 7-1.2: new low-speed USB device number 3 using xhci_hcd
[    3.692823] usb 7-1.2: New USB device found: idVendor=3D04b4, idProduct=
=3D0033, bcdDevice=3D1.00
[    3.699935] usb 7-1.2: New USB device strings: Mfr=3D0, Product=3D0, Se=
rialNumber=3D0
[    3.771984] input: HID 04b4:0033 as /devices/pci0000:00/0000:00:08.1/00=
00:72:00.4/usb7/7-1/7-1.2/7-1.2:1.0/0003:04B4:0033.0001/input/input3
[    3.772186] hid-generic 0003:04B4:0033.0001: input,hidraw0: USB HID v1.=
00 Mouse [HID 04b4:0033] on usb-0000:72:00.4-1.2/input0
[    3.843403]  sda: sda2 sda4 sda6 sda8 sda10 sda16 sda17 sda18 sda19 sda=
20 sda21 sda22 sda23 sda24 sda25 sda26 sda27 sda28 sda29 sda30 sda31 sda32=
 sda33 sda34 sda35 sda36 sda37 sda38 sda39 sda40 sda41 sda42 sda43 sda44
[    3.844217] ata3: SATA link down (SStatus 0 SControl 300)
[    3.845134] sd 1:0:0:0: [sda] Attached SCSI disk
[    3.851676] usb 7-1.4: new low-speed USB device number 4 using xhci_hcd
[    3.952874] usb 7-1.4: New USB device found: idVendor=3D046a, idProduct=
=3Dc098, bcdDevice=3D1.15
[    3.968919] usb 7-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    3.968932] usb 7-1.4: Product: CHERRY Corded Device
[    3.968938] usb 7-1.4: Manufacturer: Cherry GmbH
[    4.059172] input: Cherry GmbH CHERRY Corded Device as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.4/usb7/7-1/7-1.4/7-1.4:1.0/0003:046A:C098.0002=
/input/input4
[    4.111580] hid-generic 0003:046A:C098.0002: input,hidraw1: USB HID v1.=
11 Keyboard [Cherry GmbH CHERRY Corded Device] on usb-0000:72:00.4-1.4/inp=
ut0
[    4.119017] input: Cherry GmbH CHERRY Corded Device as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.4/usb7/7-1/7-1.4/7-1.4:1.1/0003:046A:C098.0003=
/input/input5
[    4.171368] hid-generic 0003:046A:C098.0003: input,hidraw2: USB HID v1.=
11 Device [Cherry GmbH CHERRY Corded Device] on usb-0000:72:00.4-1.4/input=
1
[    4.174847] ata4: SATA link down (SStatus 0 SControl 300)
[    4.185788] clk: Disabling unused clocks
[    4.185804] PM: genpd: Disabling unused power domains
[    4.185814] ALSA device list:
[    4.185819]   No soundcards found.
[    4.185845] Warning: unable to open an initial console.
[    4.187240] Freeing unused decrypted memory: 2036K
[    4.190269] Freeing unused kernel image (initmem) memory: 20944K
[    4.190294] Write protecting the kernel read-only data: 43008k
[    4.192594] Freeing unused kernel image (text/rodata gap) memory: 1260K
[    4.192797] Freeing unused kernel image (rodata/data gap) memory: 156K
[    4.235321] x86/mm: Checked W+X mappings: passed, no W+X pages found.
[    4.235331] Run /init as init process
[    4.235334]   with arguments:
[    4.235336]     /init
[    4.235337]     dolvm
[    4.235338]   with environment:
[    4.235339]     HOME=3D/
[    4.235341]     TERM=3Dlinux
[    4.235342]     crypt_root=3DLABEL=3Ddt8-luks
[    4.611988] udevd[1227]: starting version 3.2.14
[    4.613298] udevd[1228]: starting eudev-3.2.14
[    4.670896] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[    4.670974] thunderbolt 0000:71:00.0: 0:1: hotplug: scanning
[    4.671680] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[    4.672098] thunderbolt 0000:71:00.0: current switch config:
[    4.672103] thunderbolt 0000:71:00.0:  USB4 Switch: 8087:b26 (Revision:=
 3, TB Version: 32)
[    4.672108] thunderbolt 0000:71:00.0:   Max Port Number: 19
[    4.672111] thunderbolt 0000:71:00.0:   Config:
[    4.672113] thunderbolt 0000:71:00.0:    Upstream Port Number: 1 Depth:=
 0 Route String: 0x0 Enabled: 0, PlugEventsDelay: 10ms
[    4.672116] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[    4.672947] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[    4.675048] thunderbolt 0000:71:00.0: initializing Switch at 0x1 (depth=
: 1, up port: 1)
[    4.675245] thunderbolt 0000:71:00.0: 1: link: USB4
[    4.675248] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[    4.677413] thunderbolt 0000:71:00.0: 1: credit allocation parameters:
[    4.677416] thunderbolt 0000:71:00.0: 1:  USB3: 14
[    4.677418] thunderbolt 0000:71:00.0: 1:  DP AUX: 1
[    4.677421] thunderbolt 0000:71:00.0: 1:  DP main: 18
[    4.677423] thunderbolt 0000:71:00.0: 1:  PCIe: 32
[    4.680739] thunderbolt 0000:71:00.0: 1: DROM version: 1
[    4.681157] thunderbolt 0000:71:00.0: 1: uid: 0x643a0900808732fc
[    4.681397] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[    4.682537] thunderbolt 0000:71:00.0:  Port 1: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.682542] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.682544] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.682547] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[    4.682549] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.682552] thunderbolt 0000:71:00.0:   Shared buffering: yes
[    4.683124] thunderbolt 0000:71:00.0:  Port 2: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.683127] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.683130] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.683132] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[    4.683135] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.683137] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.683722] thunderbolt 0000:71:00.0:  Port 3: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.683725] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.683728] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.683730] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[    4.683732] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.683735] thunderbolt 0000:71:00.0:   Shared buffering: yes
[    4.684306] thunderbolt 0000:71:00.0:  Port 4: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.684309] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.684312] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.684314] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[    4.684316] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.684319] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.684321] thunderbolt 0000:71:00.0: 1:5: disabled by eeprom
[    4.684324] thunderbolt 0000:71:00.0: 1:6: disabled by eeprom
[    4.684326] thunderbolt 0000:71:00.0: 1:7: disabled by eeprom
[    4.684329] thunderbolt 0000:71:00.0: 1:8: disabled by eeprom
[    4.684457] thunderbolt 0000:71:00.0:  Port 9: 8086:b26 (Revision: 3, T=
B Version: 1, Type: PCIe (0x100102))
[    4.684460] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.684463] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.684465] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[    4.684468] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.684470] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.684581] thunderbolt 0000:71:00.0:  Port 10: 8086:b26 (Revision: 3, =
TB Version: 1, Type: PCIe (0x100101))
[    4.684584] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.684587] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.684589] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[    4.684591] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.684594] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.684596] thunderbolt 0000:71:00.0: 1:11: disabled by eeprom
[    4.684598] thunderbolt 0000:71:00.0: 1:12: disabled by eeprom
[    4.684817] thunderbolt 0000:71:00.0:  Port 13: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[    4.684821] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[    4.684823] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.684825] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.684828] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.684830] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.685046] thunderbolt 0000:71:00.0:  Port 14: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[    4.685048] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[    4.685050] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685052] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.685054] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685055] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.685364] thunderbolt 0000:71:00.0:  Port 15: 8086:b26 (Revision: 1, =
TB Version: 1, Type: Inactive (0x0))
[    4.685367] thunderbolt 0000:71:00.0:   Max hop id (in/out): 0/0
[    4.685369] thunderbolt 0000:71:00.0:   Max counters: 0
[    4.685370] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    4.685372] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    4.685374] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.685487] thunderbolt 0000:71:00.0:  Port 16: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200102))
[    4.685490] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.685492] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685494] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.685495] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685497] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.685606] thunderbolt 0000:71:00.0:  Port 17: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.685609] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.685611] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685612] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.685614] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685616] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.685726] thunderbolt 0000:71:00.0:  Port 18: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.685728] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.685730] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685732] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.685733] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685735] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.685844] thunderbolt 0000:71:00.0:  Port 19: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.685847] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.685849] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685850] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.685852] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685854] thunderbolt 0000:71:00.0:   Shared buffering: no
[    4.685856] thunderbolt 0000:71:00.0: 1: running quirk_dp_credit_alloca=
tion
[    4.685962] thunderbolt 0000:71:00.0: 1: current link speed 20.0 Gb/s
[    4.685964] thunderbolt 0000:71:00.0: 1: current link width symmetric, =
single lane
[    4.686273] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[    4.688785] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[    4.688891] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[    4.690032] thunderbolt 0-1: new device found, vendor=3D0xd4 device=3D0=
xc052
[    4.690036] thunderbolt 0-1: DELL U3225QE
[    4.690150] thunderbolt 0000:71:00.0: 1: NVM version 44.83
[    4.690592] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[    4.691830] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[    4.692397] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[    4.693488] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 0
[    4.693544] thunderbolt 0000:71:00.0: 1:1: total credits changed 60 -> =
120
[    4.693598] thunderbolt 0000:71:00.0: 1:2: total credits changed 60 -> =
0
[    4.693711] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[    4.695652] thunderbolt 0000:71:00.0: 0:1: reading NVM authentication s=
tatus of retimers
[    4.901126] thunderbolt 0000:71:00.0: 0:1: disabling sideband transacti=
ons
[    5.003594] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[    5.003599] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[    5.003602] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[    5.003679] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x789ca00=
0
[    5.003681] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000cab4=
6
[    5.003683] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x03e8000=
0
[    5.004034] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0xc=
ab46789c
[    5.004879] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[    5.006688] thunderbolt 0000:71:00.0: 1:1: reading NVM authentication s=
tatus of retimers
[    5.099907] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[    5.211108] thunderbolt 0000:71:00.0: 1:1: disabling sideband transacti=
ons
[    5.314046] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.314179] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.314234] thunderbolt 0000:71:00.0: 1:16: available bandwidth for new=
 USB3 tunnel 36000/36000 Mb/s
[    5.314366] thunderbolt 0000:71:00.0: 1:16: maximum required bandwidth =
for USB3 tunnel 9000 Mb/s
[    5.314372] thunderbolt 0000:71:00.0: 1:1: credits: allocated common: 1=
4
[    5.314377] thunderbolt 0000:71:00.0: 0:1: credits: allocated common: 6=
4
[    5.314380] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[    5.314383] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[    5.314909] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[    5.315322] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[    5.315469] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[    5.315472] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[    5.315474] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[    5.315477] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[    5.315479] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[    5.315481] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.315698] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.315701] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[    5.315703] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[    5.315705] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.315707] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.315709] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.315767] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[    5.315769] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[    5.315871] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[    5.315873] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[    5.315875] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[    5.315877] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[    5.315879] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.315882] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.316088] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[    5.316090] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[    5.316092] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[    5.316094] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.316096] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.316098] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.316195] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[    5.316393] thunderbolt 0000:71:00.0: 1:3: is unplugged (state: 7)
[    5.316492] thunderbolt 0000:71:00.0: 1:13: DP adapter HPD set, queuing=
 hotplug
[    5.316548] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[    5.316552] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[    5.316557] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[    5.316560] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[    5.316614] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[    5.316616] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[    5.316704] thunderbolt 0000:71:00.0: 0:10: DP IN available
[    5.316760] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[    5.317164] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[    5.317166] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[    5.317658] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[    5.318085] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[    5.318312] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.318363] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[    5.318490] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.318541] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[    5.318594] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[    5.318600] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 18
[    5.318604] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 1
[    5.318608] thunderbolt 0000:71:00.0: 0:1: credits: allocated DP: 2
[    5.318611] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[    5.318979] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[    5.318983] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[    5.319149] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[    5.319152] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[    5.319366] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[    5.319369] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[    5.319372] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[    5.319375] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[    5.319378] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[    5.319381] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.319585] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.319588] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[    5.319591] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[    5.319594] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.319597] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[    5.319600] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.319661] thunderbolt 0000:71:00.0: Video path activation complete
[    5.319664] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[    5.319819] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[    5.319822] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[    5.319826] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[    5.319830] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[    5.319832] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.319834] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.320032] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.320034] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[    5.320036] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[    5.320039] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.320041] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.320043] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.320100] thunderbolt 0000:71:00.0: AUX TX path activation complete
[    5.320102] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[    5.320209] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[    5.320211] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[    5.320213] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[    5.320216] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[    5.320218] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.320220] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.320427] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[    5.320429] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[    5.320431] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[    5.320433] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.320435] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.320437] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.320534] thunderbolt 0000:71:00.0: AUX RX path activation complete
[    5.320898] thunderbolt 0000:71:00.0: 0:11: DP IN available
[    5.320967] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[    5.320969] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[    5.346135] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[    5.411531] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[    5.411546] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[    5.411553] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[    5.412184] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[    5.412865] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[    5.412869] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[    5.412872] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[    5.413572] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.414174] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.415381] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.416591] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.418044] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.419267] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.420488] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.421841] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.423054] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.424259] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.425577] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.426242] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[    5.426974] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.428278] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.429488] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.430744] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.431959] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.433177] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.434391] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.435611] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.437057] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.438460] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.439837] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.441051] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.442270] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.443681] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.445081] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.446291] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.447663] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.448874] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.450084] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.451539] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.452964] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.454245] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.454250] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[    5.454256] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[    5.454883] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[    5.455786] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[    5.456607] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[    5.481034] usb 3-1: new high-speed USB device number 2 using xhci_hcd
[    5.491654] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[    5.491823] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[    5.492715] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 1e c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[    5.493312] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[    5.493551] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[    5.493557] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[    5.493908] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[    5.494353] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.494648] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[    5.494787] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[    5.494870] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.495405] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[    5.496218] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[    5.496223] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[    5.496665] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[    5.496673] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/10080 Mb/s
[    5.496831] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[    5.497330] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[    5.497571] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[    5.497753] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[    5.497759] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[    5.497762] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[    5.497842] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[    5.497845] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[    5.498201] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[    5.498907] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[    5.500240] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[    5.500245] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[    5.500249] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[    5.500252] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[    5.501032] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[    5.501675] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[    5.502409] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[    5.503226] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[    5.503919] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[    5.504645] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[    5.505238] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[    5.505834] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[    5.506424] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[    5.507014] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[    5.507330] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[    5.507336] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[    5.507677] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[    5.508267] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[    5.508271] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[    5.545927] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.545936] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.545942] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.545948] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.545953] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.545959] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.545969] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[    5.545973] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[    5.546637] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[    5.547262] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[    5.547850] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[    5.547855] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[    5.547860] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[    5.547864] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[    5.547868] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[    5.547873] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[    5.547878] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000aac2bdb4 is now Connected prev_sink=3D000000000=
0000000 edid same=3D0
[    5.548659] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.548666] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.552547] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[    5.554661] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[    5.555430] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.555435] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[    5.556372] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.556376] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[    5.556907] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.557633] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.558485] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[    5.559076] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[    5.561975] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[    5.562282] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[    5.562597] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[    5.562910] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 1e
[    5.568248] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[    5.601659] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[    5.605564] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[    5.623181] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[    5.625575] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[    5.642337] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[    5.642664] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.661717] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[    5.661737] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR3x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[    5.663851] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[    5.664453] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.664461] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.665086] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D1
[    5.665092] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000aac2bdb4
[    5.665105] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.665113] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.665118] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.665122] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.665126] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.665130] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.665879] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[    5.665885] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.665889] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.665893] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.665897] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.665901] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.665905] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.665911] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[    5.665915] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[    5.665919] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[    5.665923] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[    5.665930] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[    5.665950] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[    5.665958] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[    5.665963] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[    5.665968] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[    5.665972] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[    5.665975] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[    5.665979] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[    5.665983] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[    5.665987] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from disconnected to connected
[    5.666181] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.666187] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.666192] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.666198] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.666203] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.666209] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.666215] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[    5.666221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[    5.666226] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[    5.666262] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666282] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666389] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666400] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.666404] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666493] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666505] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.666508] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666600] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666612] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.666615] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666699] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666710] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666800] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666810] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666902] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666912] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667004] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667107] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667117] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667208] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667218] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667309] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667319] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667406] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667416] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667504] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667516] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[    5.667604] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667615] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[    5.667703] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667714] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[    5.667793] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667802] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.667880] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667889] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.667977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667989] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668069] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668143] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668150] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668225] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668232] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668308] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668316] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668390] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668398] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668473] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668481] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668556] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668564] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668638] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668646] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668745] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[    5.668822] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668834] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[    5.668921] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668933] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[    5.669020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669032] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[    5.669118] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669130] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[    5.669216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669228] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[    5.669314] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669326] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[    5.669398] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669405] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.669476] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669483] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.669556] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669563] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.669649] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669661] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[    5.669747] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[    5.669835] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669847] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[    5.669933] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669945] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[    5.670018] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670026] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[    5.670097] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670104] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[    5.670175] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670182] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[    5.670268] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670280] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670351] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670357] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670428] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670435] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670506] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670513] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[    5.670685] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[    5.670690] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[    5.670695] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[    5.670700] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[    5.670704] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[    5.670709] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670713] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670726] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[    5.670732] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670737] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670743] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[    5.670747] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[    5.670751] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[    5.670756] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[    5.670760] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[    5.670765] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[    5.670769] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[    5.670773] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[    5.670778] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[    5.670782] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[    5.670786] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[    5.670791] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[    5.670795] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[    5.670800] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[    5.670804] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[    5.670808] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[    5.670813] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[    5.670817] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[    5.670821] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[    5.670826] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[    5.670830] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[    5.670835] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[    5.670839] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[    5.670843] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[    5.670848] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[    5.670852] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[    5.670857] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[    5.670861] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[    5.670865] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[    5.670870] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[    5.670874] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[    5.670879] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[    5.670883] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[    5.670887] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[    5.670892] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[    5.670896] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.670900] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.670905] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.670909] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[    5.670914] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[    5.670918] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[    5.670923] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[    5.670926] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[    5.670931] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[    5.670934] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[    5.670939] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[    5.670942] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[    5.670946] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[    5.670949] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[    5.670952] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[    5.670955] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[    5.670958] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[    5.670961] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[    5.670964] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[    5.670967] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[    5.670971] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[    5.670975] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[    5.670979] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 16384x16384 config
[    5.670983] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[    5.670990] amdgpu 0000:72:00.0: [drm:__drm_fb_helper_initial_config_an=
d_unlock] test CRTC 0 primary plane
[    5.670996] amdgpu 0000:72:00.0: [drm:drm_fbdev_ttm_driver_fbdev_probe]=
 surface width(3840), height(2160) and bpp(32)
[    5.671086] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:500]
[    5.673361] fbcon: amdgpudrmfb (fb0) is primary device
[    5.673562] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.673583] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.674013] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.674024] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[    5.674050] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000cf608a55
[    5.674093] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674096] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674098] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674107] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674108] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674110] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674112] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674113] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674115] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674952] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[    5.674961] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00005b8d16ca: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[    5.674967] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[    5.674971] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[    5.674973] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[    5.674976] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[    5.675125] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[    5.675153] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[    5.675164] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[    5.675169] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[    5.675173] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[    5.675213] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[    5.675223] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[    5.675246] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[    5.675249] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[    5.675272] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[    5.675276] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[    5.675299] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[    5.675302] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[    5.675420] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[    5.675426] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[    5.675432] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[    5.676033] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.676039] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.676625] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(0000000008b6f5ad) mode(1)
[    5.692389] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[    5.693183] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[    5.693924] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[    5.694689] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[    5.698291] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[    5.700337] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[    5.700943] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[    5.700947] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[    5.701695] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.701699] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[    5.702565] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.702569] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[    5.702877] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.703488] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.704237] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[    5.705051] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[    5.708376] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[    5.708684] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[    5.709004] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[    5.710992] usb 3-1: New USB device found: idVendor=3D1d5c, idProduct=
=3D5801, bcdDevice=3D1.01
[    5.711430] usb 3-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    5.711432] usb 3-1: Product: USB2.0 Hub
[    5.711434] usb 3-1: Manufacturer: Fresco Logic, Inc.
[    5.713691] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[    5.717858] hub 3-1:1.0: USB hub found
[    5.717936] hub 3-1:1.0: 6 ports detected
[    5.746191] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[    5.750209] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[    5.767500] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[    5.769613] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[    5.786095] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[    5.786415] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.801914] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[    5.801933] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[    5.801952] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[    5.802478] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[    5.802781] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[    5.802787] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[    5.803722] [drm:mod_hdcp_add_display] [Link 0] > HDCP_INITIALIZED
[    5.803788] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[    5.803793] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[    5.803797] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[    5.803801] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[    5.803804] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[    5.803852] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[    5.804035] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[    5.804044] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[    5.804049] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[    5.804052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[    5.804055] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[    5.804059] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[    5.804062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[    5.805070] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[    5.810748] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[    5.810752] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[    5.810755] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[    5.810760] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[    5.810765] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[    5.811299] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[    5.811313] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[    5.826827] Console: switching to colour frame buffer device 240x67
[    5.826882] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[    5.826936] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826938] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826940] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826944] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826946] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826948] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826949] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826951] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826952] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826978] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[    5.826982] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[    5.826985] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[    5.826988] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[    5.826991] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[    5.826994] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[    5.827000] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[    5.843194] usb 4-1: new SuperSpeed Plus Gen 2x1 USB device number 2 us=
ing xhci_hcd
[    5.862132] usb 4-1: New USB device found: idVendor=3D8087, idProduct=
=3D0b40, bcdDevice=3D12.34
[    5.863371] usb 4-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    5.863373] usb 4-1: Product: USB3.0 Hub
[    5.863375] usb 4-1: Manufacturer: Intel Corporation.
[    5.864624] amdgpu 0000:72:00.0: [drm] fb0: amdgpudrmfb frame buffer de=
vice
[    5.864627] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[    5.869766] hub 4-1:1.0: USB hub found
[    5.870130] hub 4-1:1.0: 4 ports detected
[    6.271039] usb 3-1.4: new high-speed USB device number 3 using xhci_hc=
d
[    6.341937] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    6.381471] usb 3-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D4206, bcdDevice=3D6.25
[    6.382162] usb 3-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    6.382166] usb 3-1.4: Product: USB4206 Smart Hub
[    6.382169] usb 3-1.4: Manufacturer: Microchip
[    6.388024] hub 3-1.4:1.0: USB hub found
[    6.388249] hub 3-1.4:1.0: 5 ports detected
[    6.691013] usb 3-1.4.1: new high-speed USB device number 4 using xhci_=
hcd
[    6.793200] usb 3-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D4252, bcdDevice=3D2.33
[    6.796328] usb 3-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    6.796335] usb 3-1.4.1: Product: USB4206 Smart Hub
[    6.796339] usb 3-1.4.1: Manufacturer: Microchip
[    6.802824] hub 3-1.4.1:1.0: USB hub found
[    6.803057] hub 3-1.4.1:1.0: 5 ports detected
[    7.582321] usb 4-1.4: new SuperSpeed Plus Gen 2x1 USB device number 3 =
using xhci_hcd
[    7.603461] usb 4-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D7206, bcdDevice=3D6.25
[    7.604704] usb 4-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    7.604706] usb 4-1.4: Product: USB7206 Smart Hub
[    7.604709] usb 4-1.4: Manufacturer: Microchip
[    7.611995] hub 4-1.4:1.0: USB hub found
[    7.612460] hub 4-1.4:1.0: 4 ports detected
[    7.681048] usb 3-1.4.1.5: new high-speed USB device number 6 using xhc=
i_hcd
[    7.795050] usb 3-1.4.1.5: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[    7.802147] usb 3-1.4.1.5: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[    7.802154] usb 3-1.4.1.5: Product: USB2 Controller Hub
[    7.802157] usb 3-1.4.1.5: Manufacturer: Microchip Tech
[    7.841018] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[    7.841041] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[    7.871016] usb 3-1.4.3: new high-speed USB device number 7 using xhci_=
hcd
[    7.973927] usb 3-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D4216, bcdDevice=3D2.43
[    7.977119] usb 3-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    7.977126] usb 3-1.4.3: Product: USB4216 Smart Hub
[    7.977130] usb 3-1.4.3: Manufacturer: Microchip
[    7.986243] hub 3-1.4.3:1.0: USB hub found
[    7.986362] hub 3-1.4.3:1.0: 4 ports detected
[    8.062313] usb 4-1.4.1: new SuperSpeed Plus Gen 2x1 USB device number =
4 using xhci_hcd
[    8.083002] usb 4-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D7252, bcdDevice=3D2.33
[    8.085122] usb 4-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    8.085128] usb 4-1.4.1: Product: USB7206 Smart Hub
[    8.085132] usb 4-1.4.1: Manufacturer: Microchip
[    8.094939] hub 4-1.4.1:1.0: USB hub found
[    8.095326] hub 4-1.4.1:1.0: 4 ports detected
[    8.160778] usb 3-1.4.5: new high-speed USB device number 8 using xhci_=
hcd
[    8.204577] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    8.261636] usb 3-1.4.5: New USB device found: idVendor=3D0424, idProdu=
ct=3D7260, bcdDevice=3D6.25
[    8.263645] usb 3-1.4.5: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    8.263651] usb 3-1.4.5: Product: USB2 Controller Hub
[    8.263655] usb 3-1.4.5: Manufacturer: Microchip Tech
[    8.281574] hid-generic 0003:0424:7260.0004: hiddev96,hidraw3: USB HID =
v1.10 Device [Microchip Tech USB2 Controller Hub] on usb-0000:70:00.0-1.4.=
5/input1
[    8.342304] usb 4-1.4.2: new SuperSpeed USB device number 5 using xhci_=
hcd
[    8.362791] usb 4-1.4.2: New USB device found: idVendor=3D0bda, idProdu=
ct=3D8156, bcdDevice=3D31.10
[    8.364804] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 2 interface 0 altsetting 0 ep 0x83: setting to 16
[    8.365791] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 3 interface 0 altsetting 0 ep 0x83: setting to 16
[    8.367789] usb 4-1.4.2: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D6
[    8.367796] usb 4-1.4.2: Product: USB 10/100/1G/2.5G LAN
[    8.367800] usb 4-1.4.2: Manufacturer: Realtek
[    8.367802] usb 4-1.4.2: SerialNumber: 0113000001
[    8.472176] usb 4-1.4.3: new SuperSpeed Plus Gen 2x1 USB device number =
6 using xhci_hcd
[    8.481583] usb 1-6: New USB device found: idVendor=3D048d, idProduct=
=3D5711, bcdDevice=3D0.03
[    8.492528] usb 4-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D7216, bcdDevice=3D2.43
[    8.494397] usb 4-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    8.494403] usb 4-1.4.3: Product: USB7216 Smart Hub
[    8.494407] usb 4-1.4.3: Manufacturer: Microchip
[    8.505200] hub 4-1.4.3:1.0: USB hub found
[    8.505747] hub 4-1.4.3:1.0: 3 ports detected
[    8.522143] usb 1-6: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    8.522150] usb 1-6: Product: GIGABYTE Device=20
[    8.522153] usb 1-6: Manufacturer: ITE Tech. Inc.
[    8.569162] hid-generic 0003:048D:5711.0005: hiddev97,hidraw4: USB HID =
v1.10 Device [ITE Tech. Inc. GIGABYTE Device ] on usb-0000:0c:00.0-6/input=
0
[    8.606509] hid-generic 0003:048D:5711.0006: hiddev98,hidraw5: USB HID =
v1.10 Device [ITE Tech. Inc. GIGABYTE Device ] on usb-0000:0c:00.0-6/input=
1
[    8.612850] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    8.701033] usb 3-1.4.3.4: new high-speed USB device number 9 using xhc=
i_hcd
[    8.801067] usb 1-9: new high-speed USB device number 3 using xhci_hcd
[    8.805777] usb 3-1.4.3.4: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[    8.814350] usb 3-1.4.3.4: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[    8.814357] usb 3-1.4.3.4: Product: USB2 Controller Hub
[    8.814361] usb 3-1.4.3.4: Manufacturer: Microchip Tech
[    9.039348] usb 1-9: New USB device found: idVendor=3D0489, idProduct=
=3De124, bcdDevice=3D1.00
[    9.060178] usb 1-9: New USB device strings: Mfr=3D5, Product=3D6, Seri=
alNumber=3D7
[    9.060186] usb 1-9: Product: Wireless_Device
[    9.060190] usb 1-9: Manufacturer: MediaTek Inc.
[    9.060193] usb 1-9: SerialNumber: 000000000
[   32.984803] PM: Image not found (code -22)
[   33.014550] XFS (dm-3): Mounting V5 Filesystem 2dde3c3b-d250-4709-a1fd-=
a1fc7da7be51
[   33.021918] XFS (dm-3): Ending clean mount
[   34.392216] ACPI Warning: SystemIO range 0x0000000000000B00-0x000000000=
0000B08 conflicts with OpRegion 0x0000000000000B00-0x0000000000000B0F (\GS=
A1.SMBI) (20260408/utaddress-204)
[   34.392226] ACPI: OSL: Resource conflict; ACPI support missing from dri=
ver?
[   34.413130] r8169 0000:05:00.0 enp5s0: renamed from eth0
[   34.426864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   34.427006] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427011] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427014] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427021] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427023] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427026] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427028] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427031] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427033] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   34.427069] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   34.427075] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   34.427079] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   34.427084] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   34.427088] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   34.427092] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   34.428537] mt7925e 0000:06:00.0: enabling device (0000 -> 0002)
[   34.432676] amdxdna 0000:73:00.1: [drm] Load firmware amdnpu/1502_00/np=
u_7.sbin
[   34.432684] snd_hda_intel 0000:72:00.1: enabling device (0000 -> 0002)
[   34.432684] amdxdna 0000:73:00.1: enabling device (0000 -> 0002)
[   34.434123] mt7925e 0000:06:00.0: ASIC revision: 79250000
[   34.434376] snd_hda_intel 0000:72:00.6: enabling device (0000 -> 0002)
[   34.435371] amdxdna 0000:73:00.1: [drm:aiem_psp_create [amdxdna]] no ce=
rt fw
[   34.445341] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   34.455922] usbcore: registered new device driver r8152-cfgselector
[   34.456381] snd_hda_intel 0000:72:00.1: bound 0000:72:00.0 (ops 0xfffff=
fff82bd4840)
[   34.457200] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[   34.457214] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[   34.457219] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[   34.457223] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[   34.458023] input: HD-Audio Generic HDMI/DP,pcm=3D3 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input6
[   34.458114] input: HD-Audio Generic HDMI/DP,pcm=3D7 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input7
[   34.458190] input: HD-Audio Generic HDMI/DP,pcm=3D8 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input8
[   34.458268] input: HD-Audio Generic HDMI/DP,pcm=3D9 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input9
[   34.464442] snd_hda_codec_alc882 hdaudioC1D0: autoconfig for ALC1220: l=
ine_outs=3D1 (0x14/0x0/0x0/0x0/0x0) type:line
[   34.464457] snd_hda_codec_alc882 hdaudioC1D0:    speaker_outs=3D0 (0x0/=
0x0/0x0/0x0/0x0)
[   34.464460] snd_hda_codec_alc882 hdaudioC1D0:    hp_outs=3D1 (0x1b/0x0/=
0x0/0x0/0x0)
[   34.464462] snd_hda_codec_alc882 hdaudioC1D0:    mono: mono_out=3D0x0
[   34.464464] snd_hda_codec_alc882 hdaudioC1D0:    dig-out=3D0x1e/0x0
[   34.464466] snd_hda_codec_alc882 hdaudioC1D0:    inputs:
[   34.464469] snd_hda_codec_alc882 hdaudioC1D0:      Rear Mic=3D0x18
[   34.464471] snd_hda_codec_alc882 hdaudioC1D0:      Front Mic=3D0x19
[   34.482524] input: HD-Audio Generic Rear Mic as /devices/pci0000:00/000=
0:00:08.1/0000:72:00.6/sound/card1/input10
[   34.482632] input: HD-Audio Generic Front Mic as /devices/pci0000:00/00=
00:00:08.1/0000:72:00.6/sound/card1/input11
[   34.482734] input: HD-Audio Generic Line Out as /devices/pci0000:00/000=
0:00:08.1/0000:72:00.6/sound/card1/input12
[   34.482833] input: HD-Audio Generic Front Headphone as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.6/sound/card1/input13
[   34.486062] Bluetooth: Core ver 2.22
[   34.486079] NET: Registered PF_BLUETOOTH protocol family
[   34.486081] Bluetooth: HCI device and connection manager initialized
[   34.486083] Bluetooth: HCI socket layer initialized
[   34.486086] Bluetooth: L2CAP socket layer initialized
[   34.486090] Bluetooth: SCO socket layer initialized
[   34.490232] btusb 1-9:1.2: failed to enumerate endpoints
[   34.490252] usbcore: registered new interface driver btusb
[   34.501779] Bluetooth: hci0: Loading BT firmware: mediatek/mt7925/BT_RA=
M_CODE_MT7925_1_1_hdr.bin
[   34.501784] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build T=
ime: 20261016233221
[   34.510793] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[   34.510834] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[   34.510862] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[   34.510888] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[   34.510915] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[   34.510941] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[   34.510967] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[   34.510992] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[   34.511018] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[   34.511044] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[   34.511070] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[   34.511393] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[   34.513948] mt7925e 0000:06:00.0: Loading firmware patch: mediatek/mt79=
25/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
[   34.514267] mt7925e 0000:06:00.0: HW/SW Version: 0x8a108a10, Build Time=
: 20261016232915a
[   34.550890] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[   34.551231] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[   34.551388] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10df78000 size 0x2000
[   34.551433] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10df7a000 size 0x2000
[   34.551463] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10df7c000 size 0x2000
[   34.551490] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10df7e000 size 0x2000
[   34.551516] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[   34.551707] [drm] Initialized amdxdna_accel_driver 0.10.0 for 0000:73:0=
0.1 on minor 0
[   34.574873] r8152-cfgselector 4-1.4.2: reset SuperSpeed USB device numb=
er 5 using xhci_hcd
[   34.704384] usbcore: registered new interface driver r8152
[   34.764023] r8152 4-1.4.2:1.0 enp112s0u1u4u2: renamed from eth0
[   34.855719] mt7925e 0000:06:00.0: WM Firmware Version: ____000000, Buil=
d Time: 20261016233029
[   35.295849] Adding 67108860k swap on /dev/mapper/vg08-dt8--swap.  Prior=
ity:-1 extents:1 across:67108860k SS
[   35.335268] XFS (dm-4): Mounting V5 Filesystem 2b1e7db6-c6c2-470d-9b1a-=
54ead199e432
[   35.343396] XFS (dm-4): Ending clean mount
[   35.346246] XFS (dm-5): Mounting V5 Filesystem 9369d250-8672-4de2-8555-=
cfd26954c434
[   35.353787] XFS (dm-5): Ending clean mount
[   35.472478] mt7925e 0000:06:00.0 wlp6s0: renamed from wlan0
[   35.582836] elogind-daemon[2890]: New seat seat0.
[   35.586550] elogind-daemon[2890]: Watching system buttons on /dev/input=
/event4 (Cherry GmbH CHERRY Corded Device)
[   35.589446] elogind-daemon[2890]: Watching system buttons on /dev/input=
/event1 (Power Button)
[   35.589461] elogind-daemon[2890]: Watching system buttons on /dev/input=
/event0 (Power Button)
[   35.986100] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   35.986103] Bluetooth: BNEP filters: protocol multicast
[   35.986106] Bluetooth: BNEP socket layer initialized
[   36.038246] thunderbolt 0000:71:00.0: 1:1: credits: allocated common: 3=
2
[   36.038255] thunderbolt 0000:71:00.0: 0:1: credits: allocated common: 6=
4
[   36.038259] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[   36.038367] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[   36.038497] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[   36.038501] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[   36.038504] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   36.038507] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[   36.038510] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   36.038513] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   36.038690] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   36.038691] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[   36.038693] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[   36.038695] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   36.038697] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   36.038699] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   36.038750] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[   36.038751] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[   36.038828] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[   36.038830] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[   36.038832] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[   36.038835] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[   36.038837] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   36.038839] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   36.039009] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   36.039011] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[   36.039013] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   36.039014] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   36.039016] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   36.039018] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   36.039102] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[   36.339815] Bluetooth: hci0: Device setup in 1806214 usecs
[   36.339823] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection =
command is advertised, but not supported.
[   36.508643] Bluetooth: hci0: AOSP extensions version v1.00
[   36.508649] Bluetooth: hci0: AOSP quality report is supported
[   36.508841] Bluetooth: MGMT ver 1.23
[   36.510724] r8169 0000:05:00.0 enp5s0: PHY [r8169-0-500:00] driver [Rea=
ltek Internal NBASE-T PHY] (irq=3DMAC)
[   37.104211] pcieport 0000:0f:00.0: pciehp: Slot(0): Card present
[   37.104218] pcieport 0000:0f:00.0: pciehp: Slot(0): Link Up
[   37.241097] pci 0000:10:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Upstream Port
[   37.241144] pci 0000:10:00.0: PCI bridge to [bus 00]
[   37.241156] pci 0000:10:00.0:   bridge window [io  0x0000-0x0fff]
[   37.241162] pci 0000:10:00.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   37.241180] pci 0000:10:00.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   37.241201] pci 0000:10:00.0: enabling Extended Tags
[   37.241396] pci 0000:10:00.0: supports D1 D2
[   37.241399] pci 0000:10:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[   37.254094] pci 0000:10:00.0: 2.000 Gb/s available PCIe bandwidth, limi=
ted by 2.5 GT/s PCIe x1 link at 0000:0f:00.0 (capable of 8.000 Gb/s with 2=
.5 GT/s PCIe x4 link)
[   37.254270] pci 0000:10:00.0: Adding to iommu group 26
[   37.254320] pcieport 0000:0f:00.0: ASPM: current common clock configura=
tion is inconsistent, reconfiguring
[   37.271067] pci 0000:10:00.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   37.271295] pci 0000:11:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   37.271342] pci 0000:11:00.0: PCI bridge to [bus 00]
[   37.271355] pci 0000:11:00.0:   bridge window [io  0x0000-0x0fff]
[   37.271362] pci 0000:11:00.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   37.271381] pci 0000:11:00.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   37.271406] pci 0000:11:00.0: enabling Extended Tags
[   37.271607] pci 0000:11:00.0: supports D1 D2
[   37.271610] pci 0000:11:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[   37.271976] pci 0000:11:00.0: Adding to iommu group 26
[   37.272117] pci 0000:11:01.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   37.272163] pci 0000:11:01.0: PCI bridge to [bus 00]
[   37.272176] pci 0000:11:01.0:   bridge window [io  0x0000-0x0fff]
[   37.272182] pci 0000:11:01.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   37.272201] pci 0000:11:01.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   37.272226] pci 0000:11:01.0: enabling Extended Tags
[   37.272420] pci 0000:11:01.0: supports D1 D2
[   37.272421] pci 0000:11:01.0: PME# supported from D0 D1 D2 D3hot D3cold
[   37.272729] pci 0000:11:01.0: Adding to iommu group 26
[   37.272863] pci 0000:11:02.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   37.272907] pci 0000:11:02.0: PCI bridge to [bus 00]
[   37.272917] pci 0000:11:02.0:   bridge window [io  0x0000-0x0fff]
[   37.272922] pci 0000:11:02.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   37.272939] pci 0000:11:02.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   37.272962] pci 0000:11:02.0: enabling Extended Tags
[   37.273143] pci 0000:11:02.0: supports D1 D2
[   37.273145] pci 0000:11:02.0: PME# supported from D0 D1 D2 D3hot D3cold
[   37.273447] pci 0000:11:02.0: Adding to iommu group 26
[   37.273574] pci 0000:11:03.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   37.273619] pci 0000:11:03.0: PCI bridge to [bus 00]
[   37.273630] pci 0000:11:03.0:   bridge window [io  0x0000-0x0fff]
[   37.273635] pci 0000:11:03.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   37.273652] pci 0000:11:03.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   37.273674] pci 0000:11:03.0: enabling Extended Tags
[   37.273858] pci 0000:11:03.0: supports D1 D2
[   37.273859] pci 0000:11:03.0: PME# supported from D0 D1 D2 D3hot D3cold
[   37.274166] pci 0000:11:03.0: Adding to iommu group 26
[   37.274295] pci 0000:11:04.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   37.274337] pci 0000:11:04.0: PCI bridge to [bus 00]
[   37.274347] pci 0000:11:04.0:   bridge window [io  0x0000-0x0fff]
[   37.274352] pci 0000:11:04.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   37.274370] pci 0000:11:04.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   37.274395] pci 0000:11:04.0: enabling Extended Tags
[   37.274583] pci 0000:11:04.0: supports D1 D2
[   37.274584] pci 0000:11:04.0: PME# supported from D0 D1 D2 D3hot D3cold
[   37.274886] pci 0000:11:04.0: Adding to iommu group 26
[   37.274972] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   37.274993] pci 0000:11:00.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   37.275005] pci 0000:11:01.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   37.275018] pci 0000:11:02.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   37.275031] pci 0000:11:03.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   37.275043] pci 0000:11:04.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   37.275136] pci 0000:11:00.0: PCI bridge to [bus 12-3f]
[   37.275156] pci_bus 0000:12: busn_res: [bus 12-3f] end is updated to 12
[   37.275246] pci 0000:11:01.0: PCI bridge to [bus 13-3f]
[   37.275265] pci_bus 0000:13: busn_res: [bus 13-3f] end is updated to 21
[   37.275355] pci 0000:11:02.0: PCI bridge to [bus 22-3f]
[   37.275374] pci_bus 0000:22: busn_res: [bus 22-3f] end is updated to 30
[   37.275463] pci 0000:11:03.0: PCI bridge to [bus 31-3f]
[   37.275482] pci_bus 0000:31: busn_res: [bus 31-3f] end is updated to 3e
[   37.275574] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   37.275593] pci_bus 0000:3f: busn_res: [bus 3f] end is updated to 3f
[   37.275600] pci_bus 0000:11: busn_res: [bus 11-3f] end is updated to 3f
[   37.275608] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref] to [bus 12] (unused)
[   37.275610] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff] to [bus 12] (unused)
[   37.275612] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 13-21] add_size 200000 add_align 100000
[   37.275615] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 13-21] add_size 200000 add_align 100000
[   37.275617] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 22-30] add_size 200000 add_align 100000
[   37.275619] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 22-30] add_size 200000 add_align 100000
[   37.275621] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 31-3e] add_size 200000 add_align 100000
[   37.275623] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 31-3e] add_size 200000 add_align 100000
[   37.275625] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref] to [bus 3f] (unused)
[   37.275626] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff] to [bus 3f] (unused)
[   37.275631] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 11-3f] add_size 600000 add_align 100000
[   37.275635] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 11-3f] add_size 600000 add_align 100000
[   37.275642] pci 0000:10:00.0: bridge window [mem 0xc4000000-0xdbffffff]=
: assigned
[   37.275644] pci 0000:10:00.0: bridge window [mem 0xd800000000-0xf7fffff=
fff 64bit pref]: assigned
[   37.275646] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   37.275648] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   37.275650] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   37.275652] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   37.275656] pci 0000:11:01.0: bridge window [mem 0xc4000000-0xcbefffff]=
: assigned
[   37.275658] pci 0000:11:01.0: bridge window [mem 0xd800000000-0xe2aa9ff=
fff 64bit pref]: assigned
[   37.275660] pci 0000:11:02.0: bridge window [mem 0xcbf00000-0xd3dfffff]=
: assigned
[   37.275662] pci 0000:11:02.0: bridge window [mem 0xe2aaa00000-0xed553ff=
fff 64bit pref]: assigned
[   37.275664] pci 0000:11:03.0: bridge window [mem 0xd3e00000-0xdbcfffff]=
: assigned
[   37.275666] pci 0000:11:03.0: bridge window [mem 0xed55400000-0xf7ffdff=
fff 64bit pref]: assigned
[   37.275667] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275669] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275671] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275672] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275674] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275675] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275677] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275679] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275680] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275682] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275685] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275686] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275688] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275689] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275691] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275692] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275694] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275695] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275697] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275698] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275701] pci 0000:11:00.0: PCI bridge to [bus 12]
[   37.275719] pci 0000:11:01.0: PCI bridge to [bus 13-21]
[   37.275726] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xcbeffff=
f]
[   37.275731] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xe2aa9=
fffff 64bit pref]
[   37.275740] pci 0000:11:02.0: PCI bridge to [bus 22-30]
[   37.275746] pci 0000:11:02.0:   bridge window [mem 0xcbf00000-0xd3dffff=
f]
[   37.275752] pci 0000:11:02.0:   bridge window [mem 0xe2aaa00000-0xed553=
fffff 64bit pref]
[   37.275760] pci 0000:11:03.0: PCI bridge to [bus 31-3e]
[   37.275767] pci 0000:11:03.0:   bridge window [mem 0xd3e00000-0xdbcffff=
f]
[   37.275772] pci 0000:11:03.0:   bridge window [mem 0xed55400000-0xf7ffd=
fffff 64bit pref]
[   37.275781] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   37.275798] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   37.275805] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[   37.275810] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[   37.275818] pcieport 0000:0f:00.0: PCI bridge to [bus 10-3f]
[   37.275821] pcieport 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[   37.275824] pcieport 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdb=
ffffff]
[   37.275827] pcieport 0000:0f:00.0:   bridge window [mem 0xd800000000-0x=
f7ffffffff 64bit pref]
[   37.275831] PCI: No. 2 try to assign unassigned res
[   37.275834] pcieport 0000:0f:00.0: bridge window [io  0xb000-0xdfff]: r=
eleasing
[   37.275838] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref disabled] to [bus 12] (unused)
[   37.275840] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff disabled] to [bus 12] (unused)
[   37.275842] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref disabled] to [bus 3f] (unused)
[   37.275844] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff disabled] to [bus 3f] (unused)
[   37.275849] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: can=
't assign; no space
[   37.275850] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: fai=
led to assign
[   37.275852] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: can=
't assign; no space
[   37.275854] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: fai=
led to assign
[   37.275856] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   37.275858] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   37.275860] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   37.275861] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   37.275865] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275866] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275868] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275870] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275871] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275873] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275874] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275876] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275878] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275879] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275881] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275883] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275884] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275886] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275888] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275889] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275891] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275892] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275894] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   37.275895] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   37.275898] pci 0000:11:00.0: PCI bridge to [bus 12]
[   37.275915] pci 0000:11:01.0: PCI bridge to [bus 13-21]
[   37.275922] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xcbeffff=
f]
[   37.275927] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xe2aa9=
fffff 64bit pref]
[   37.275936] pci 0000:11:02.0: PCI bridge to [bus 22-30]
[   37.275942] pci 0000:11:02.0:   bridge window [mem 0xcbf00000-0xd3dffff=
f]
[   37.275948] pci 0000:11:02.0:   bridge window [mem 0xe2aaa00000-0xed553=
fffff 64bit pref]
[   37.275956] pci 0000:11:03.0: PCI bridge to [bus 31-3e]
[   37.275963] pci 0000:11:03.0:   bridge window [mem 0xd3e00000-0xdbcffff=
f]
[   37.275970] pci 0000:11:03.0:   bridge window [mem 0xed55400000-0xf7ffd=
fffff 64bit pref]
[   37.275979] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   37.275996] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   37.276002] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[   37.276007] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[   37.276016] pcieport 0000:0f:00.0: PCI bridge to [bus 10-3f]
[   37.276019] pcieport 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdb=
ffffff]
[   37.276022] pcieport 0000:0f:00.0:   bridge window [mem 0xd800000000-0x=
f7ffffffff 64bit pref]
[   37.276304] pcieport 0000:10:00.0: enabling device (0000 -> 0002)
[   37.276914] pcieport 0000:11:01.0: enabling device (0000 -> 0002)
[   37.277056] pcieport 0000:11:01.0: pciehp: Slot #1 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   37.277506] pcieport 0000:11:02.0: enabling device (0000 -> 0002)
[   37.277652] pcieport 0000:11:02.0: pciehp: Slot #2 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   37.278096] pcieport 0000:11:03.0: enabling device (0000 -> 0002)
[   37.278248] pcieport 0000:11:03.0: pciehp: Slot #3 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   40.801995] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[   40.861190] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[   40.880895] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[   42.867796] r8169 0000:05:00.0 enp5s0: configuring for phy/internal lin=
k mode
[   42.891069] bridge: filtering via arp/ip/ip6tables is no longer availab=
le by default. Update your scripts to load br_netfilter if you need this.
[   46.018593] r8169 0000:05:00.0 enp5s0: Link is Up - 1Gbps/Full - flow c=
ontrol off
[   46.796415] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   46.796508] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796513] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796521] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796523] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796526] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796528] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796530] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796532] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   46.796554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   46.796560] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   46.796564] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   46.796569] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   46.796573] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   46.796577] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   52.950700] elogind-daemon[2890]: New session 2 of user achim.
[   52.989005] elogind-daemon[2890]: PID 4179 for service 'openrc-user' ui=
d 1001 inherited audit session 2 from its parent, ignoring inherited audit=
 ID.
[   88.367345] PM: suspend entry (deep)
[   88.382369] Filesystems sync: 0.014 seconds
[   88.388271] Freezing user space processes
[   88.389418] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[   88.389421] OOM killer disabled.
[   88.389423] Freezing remaining freezable tasks
[   88.390514] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[   88.390533] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[   88.402804] queueing ieee80211 work while going to suspend
[   88.415468] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[   88.415478] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[   88.419072] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[   88.419078] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000758c2cd5
[   88.419086] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.419179] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[   88.419198] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[   88.419254] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   88.419257] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   88.419259] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   88.419262] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   88.419265] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   88.419273] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   88.419281] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[   88.432037] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[   88.432049] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   88.432053] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[   88.432063] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   88.435165] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[   88.435373] ata2.00: Entering standby power mode
[   88.448706] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[   88.448717] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[   88.448752] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[   88.487968] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   88.488406] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   88.505449] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   88.515913] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   88.515929] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   88.516651] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[   88.517254] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[   88.517278] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[   88.517300] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000e14a8f91) mode(1)
[   88.517305] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   88.517309] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   88.517311] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   88.517955] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   88.517963] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   88.517967] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[   88.517971] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   88.517974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   88.517979] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[   88.518011] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[   88.525541] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   89.786327] PM: suspend devices took 1.400 seconds
[   89.978991] thunderbolt 0000:71:00.0: suspending...
[   89.978996] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[   89.979725] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[   89.980329] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[   89.980390] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[   89.980801] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[   89.981298] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[   89.981695] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[   89.981698] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[   89.981920] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   89.982044] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   89.982094] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[   89.982227] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 18
[   89.982230] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 1
[   89.982232] thunderbolt 0000:71:00.0: 0:1: credits: released DP: 2
[   89.982239] thunderbolt 0000:71:00.0: 0: suspending switch
[   89.982241] thunderbolt 0000:71:00.0: 1: suspending switch
[   89.982244] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[   89.982884] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[   89.984095] thunderbolt 0000:71:00.0: suspend finished
[   89.984097] thunderbolt 0000:71:00.0: stopping RX ring 0
[   89.984101] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[   89.984116] thunderbolt 0000:71:00.0: stopping TX ring 0
[   89.984120] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[   89.984131] thunderbolt 0000:71:00.0: control channel stopped
[   90.162280] ACPI: PM: Preparing to enter system sleep state S3
[   90.465226] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   90.472301] ACPI: PM: Saving platform NVS memory
[   90.472513] Disabling non-boot CPUs ...
[   90.472515] Wakeup pending. Abort CPU freeze
[   90.472515] Non-boot CPUs are not disabled
[   90.472533] ACPI: PM: Waking up from system sleep state S3
[   90.948323] thunderbolt 0000:71:00.0: control channel starting...
[   90.948331] thunderbolt 0000:71:00.0: starting TX ring 0
[   90.948342] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[   90.948346] thunderbolt 0000:71:00.0: starting RX ring 0
[   90.948355] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[   90.948365] thunderbolt 0000:71:00.0: resuming...
[   90.948368] thunderbolt 0000:71:00.0: 0: resuming switch
[   90.948371] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[   90.948794] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   90.948965] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   90.948973] thunderbolt 0000:71:00.0: 0: disabling wakeup
[   90.952043] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[   90.952125] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[   90.952204] thunderbolt 0000:71:00.0: 0:1: is connected, link is not up=
 (state: 1), retrying...
[   90.964562] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[   90.965838] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[   91.055460] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[   91.055846] thunderbolt 0000:71:00.0: 1: resuming switch
[   91.056173] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[   91.056708] thunderbolt 0000:71:00.0: 1: link: USB4
[   91.056715] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[   91.057173] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[   91.057233] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[   91.057289] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   91.057292] thunderbolt 0000:71:00.0: 1: disabling wakeup
[   91.057861] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[   91.058933] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[   91.059723] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[   91.062163] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[   91.062271] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[   91.062280] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   91.062619] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[   91.063218] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[   91.063645] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[   91.063930] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[   91.065204] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[   91.065786] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[   91.067062] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[   91.067765] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[   91.067768] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[   91.067770] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   91.067848] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x30f5400=
0
[   91.067851] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x00003b5=
b
[   91.067853] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[   91.068206] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x3=
b5b30f5
[   91.069061] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[   91.069323] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[   91.069326] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[   91.069455] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[   91.069586] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[   91.070094] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[   91.070506] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[   91.070658] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[   91.070661] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[   91.070664] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   91.070667] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[   91.070669] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   91.070671] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.070876] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   91.070879] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[   91.070881] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[   91.070884] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   91.070886] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   91.070888] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.070947] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[   91.070949] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[   91.071068] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[   91.071071] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[   91.071073] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[   91.071076] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[   91.071078] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   91.071081] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   91.071288] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   91.071290] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[   91.071293] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   91.071296] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   91.071298] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   91.071300] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.071394] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[   91.071551] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[   91.071554] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[   91.071691] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[   91.071945] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[   91.072114] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[   91.072116] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[   91.072118] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   91.072121] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[   91.072123] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   91.072125] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.072325] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   91.072327] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[   91.072330] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[   91.072332] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   91.072334] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   91.072337] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.072395] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[   91.072397] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[   91.072500] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[   91.072502] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[   91.072504] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[   91.072507] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[   91.072509] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   91.072512] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.072719] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   91.072721] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[   91.072723] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   91.072726] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   91.072728] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   91.072730] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.072824] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[   91.072972] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[   91.175283] thunderbolt 0000:71:00.0: resume finished
[   91.175336] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[   91.175368] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[   91.175488] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[   91.175493] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[   91.175582] thunderbolt 0000:71:00.0: 0:10: DP IN available
[   91.175654] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[   91.176110] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[   91.176116] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[   91.176616] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[   91.177059] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[   91.177295] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   91.177350] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[   91.177486] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   91.177560] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[   91.177623] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[   91.177638] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 18
[   91.177643] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 1
[   91.177647] thunderbolt 0000:71:00.0: 0:1: credits: allocated DP: 2
[   91.177649] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[   91.178027] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[   91.178030] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[   91.178201] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[   91.178204] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[   91.178521] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[   91.178524] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[   91.178528] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[   91.178531] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[   91.178533] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[   91.178536] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   91.178750] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   91.178752] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[   91.178755] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[   91.178758] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   91.178760] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[   91.178763] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.178823] thunderbolt 0000:71:00.0: Video path activation complete
[   91.178825] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[   91.178995] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[   91.178997] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[   91.179000] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[   91.179003] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[   91.179005] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   91.179008] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   91.179213] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   91.179215] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[   91.179218] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[   91.179220] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   91.179222] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   91.179225] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.179286] thunderbolt 0000:71:00.0: AUX TX path activation complete
[   91.179289] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[   91.179397] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[   91.179399] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[   91.179402] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[   91.179405] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[   91.179407] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   91.179410] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   91.179621] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   91.179623] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[   91.179626] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[   91.179629] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   91.179631] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   91.179634] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   91.179734] thunderbolt 0000:71:00.0: AUX RX path activation complete
[   91.180123] thunderbolt 0000:71:00.0: 0:11: DP IN available
[   91.180181] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[   91.180184] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[   91.180190] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[   91.180195] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[   91.180199] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[   91.205276] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.290430] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.361209] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[   91.361216] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[   91.363283] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[   91.363302] amdgpu 0000:72:00.0: PSP is resuming...
[   91.369964] xhci_hcd 0000:0c:00.0: xHC error in resume, USBSTS 0x411, R=
einit
[   91.369967] usb usb1: root hub lost power or was reset
[   91.369969] usb usb2: root hub lost power or was reset
[   91.372643] nvme nvme0: D3 entry latency set to 10 seconds
[   91.374618] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.375682] nvme nvme0: 16/0/0 default/read/poll queues
[   91.386101] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[   91.460478] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.540397] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.595723] usb 1-6: WARN: invalid context state for evaluate context c=
ommand.
[   91.620503] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.688446] ata3: SATA link down (SStatus 0 SControl 300)
[   91.688473] ata1: SATA link down (SStatus 0 SControl 300)
[   91.688500] ata4: SATA link down (SStatus 0 SControl 300)
[   91.700066] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.735322] usb 1-6: reset full-speed USB device number 2 using xhci_hc=
d
[   91.780367] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.845008] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[   91.851573] sd 1:0:0:0: [sda] Starting disk
[   91.858138] ata2.00: configured for UDMA/133
[   91.858215] ata2.00: Entering active power mode
[   91.860189] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   91.940224] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   92.020441] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   92.100136] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   92.180125] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   92.218621] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[   92.226496] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[   92.226499] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[   92.226502] amdgpu 0000:72:00.0: SMU is resuming...
[   92.252312] amdgpu 0000:72:00.0: SMU is resumed successfully!
[   92.260355] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   92.260380] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[   92.260405] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[   92.261249] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[   92.261260] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[   92.261265] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[   92.261891] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[   92.262805] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[   92.262809] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[   92.262812] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[   92.263631] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[   92.263655] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   92.263663] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[   92.263668] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[   92.263672] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[   92.263710] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   92.263716] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[   92.263738] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[   92.263741] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[   92.263763] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[   92.263767] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[   92.263788] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[   92.263791] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[   92.264126] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[   92.264143] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   92.264149] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   92.264153] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[   92.264160] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   92.264163] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   92.264166] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[   92.264171] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   92.264174] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   92.264177] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[   92.264998] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[   92.265002] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[   92.265005] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[   92.265639] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[   92.266527] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[   92.266531] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[   92.266534] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[   92.267251] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   92.267856] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.269076] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.270521] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.271987] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.273258] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.274634] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.275097] usb 1-9: reset high-speed USB device number 3 using xhci_hc=
d
[   92.275843] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.277071] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.278377] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.279735] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.280958] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.282269] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.283493] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.284712] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.285937] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.287418] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.288843] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.290066] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.291442] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.292667] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.294040] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.295261] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.296478] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.297843] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.299057] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.300276] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.301718] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.303121] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.304441] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.305583] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.306854] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.308245] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   92.308250] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[   92.308254] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[   92.309094] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[   92.309870] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[   92.310464] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[   92.340207] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   92.345849] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[   92.346723] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 1e c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[   92.347320] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[   92.348064] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[   92.349164] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[   92.349989] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[   92.350584] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[   92.350588] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[   92.351184] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[   92.351922] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[   92.352550] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[   92.353145] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[   92.354268] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[   92.354273] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[   92.354277] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[   92.354281] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[   92.354872] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[   92.355471] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[   92.356094] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[   92.356688] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[   92.357281] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[   92.357878] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[   92.358474] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[   92.359079] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[   92.359671] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[   92.360269] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[   92.360580] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[   92.360584] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[   92.360922] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[   92.361514] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[   92.361519] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[   92.395178] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[   92.395514] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[   92.395522] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[   92.395768] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   92.397940] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[   92.397995] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   92.398080] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   92.398087] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   92.398091] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   92.398095] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   92.398099] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   92.398102] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   92.398111] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[   92.398114] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[   92.398285] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[   92.398289] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/10080 Mb/s
[   92.398712] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[   92.398928] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[   92.399335] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[   92.399351] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[   92.399354] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[   92.399356] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[   92.399432] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[   92.399434] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[   92.399927] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[   92.399931] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[   92.399934] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[   92.399936] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[   92.399939] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[   92.399943] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[   92.399946] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D000000008fd8657b is now Connected prev_sink=3D00000000a=
ac2bdb4 edid same=3D1
[   92.401533] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   92.401538] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   92.405191] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[   92.407280] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[   92.408025] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   92.408029] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[   92.408840] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   92.408844] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[   92.409144] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   92.409749] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   92.410491] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[   92.411247] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[   92.414523] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[   92.414834] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[   92.415147] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 1e
[   92.420739] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[   92.454113] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[   92.458213] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[   92.475560] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[   92.478084] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[   92.494662] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[   92.495016] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   92.515877] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[   92.515894] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR3x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[   92.518023] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[   92.518627] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   92.518635] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   92.519394] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[   92.519399] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
0000008fd8657b
[   92.519410] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   92.519415] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   92.519420] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   92.519423] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   92.519427] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   92.519431] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   92.520041] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[   92.520047] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   92.520051] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   92.520055] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   92.520058] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   92.520062] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   92.520066] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   92.520070] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   92.520074] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   92.520078] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   92.520081] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[   92.520112] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520124] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520128] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   92.520132] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   92.520135] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[   92.520146] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520157] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520161] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   92.520163] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   92.520166] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[   92.520177] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520188] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520192] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   92.520195] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   92.520197] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[   92.520208] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520219] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   92.520223] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   92.520226] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   92.520228] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[   92.520312] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.520329] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.520449] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.520455] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   92.520473] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000679cc404
[   92.520513] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520518] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520528] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520530] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520531] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520533] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520535] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520536] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.520544] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[   92.520550] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00005b8d16ca: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[   92.520555] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[   92.520559] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[   92.520561] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[   92.520564] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[   92.520726] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[   92.521043] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000004357c9e8) mode(1)
[   92.536753] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[   92.537474] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[   92.538205] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[   92.538801] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[   92.542682] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[   92.544847] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[   92.545651] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[   92.545656] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[   92.546259] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   92.546264] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[   92.546869] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   92.546873] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[   92.547348] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   92.548066] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   92.548684] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[   92.549291] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[   92.549715] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[   92.549725] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[   92.549732] [drm:dal_ddc_open] dal_ddc_open():569
[   92.549737] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[   92.550381] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[   92.550389] [drm:dal_ddc_open] dal_ddc_open():569
[   92.550395] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[   92.551029] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[   92.551038] [drm:dal_ddc_open] dal_ddc_open():569
[   92.551044] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[   92.551678] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[   92.551686] [drm:dal_ddc_open] dal_ddc_open():569
[   92.551692] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[   92.553177] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 00 00 =
80 02
[   92.553187] amdgpu 0000:72:00.0: [drm:dp_parse_link_loss_status] dp_par=
se_link_loss_status: Link Status changed.
[   92.553481] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[   92.554351] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 01
[   92.554356] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] Status:=20
[   92.554362] amdgpu 0000:72:00.0: [drm:handle_hpd_rx_irq] queue work to =
handle hpd_rx offload work
[   92.554903] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[   92.555221] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[   92.560303] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[   92.592195] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[   92.596122] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[   92.613363] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[   92.616055] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[   92.632633] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[   92.632961] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   92.646129] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[   92.646147] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[   92.646167] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[   92.646860] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[   92.647357] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[   92.647362] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[   92.647369] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[   92.648508] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   92.648516] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[   92.648523] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   92.648527] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   92.648531] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   92.648534] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   92.648587] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[   92.649492] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   92.649506] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[   92.649513] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[   92.649518] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.649523] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[   92.649527] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[   92.649532] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.649536] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[   92.649540] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[   92.649545] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.649545] amdgpu 0000:72:00.0: [drm:dp_parse_link_loss_status] dp_par=
se_link_loss_status: Link Status changed.
[   92.649549] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   92.649553] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   92.649558] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.649562] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   92.649567] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[   92.649572] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   92.649576] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[   92.649581] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[   92.649585] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.649590] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[   92.649594] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[   92.649599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.649603] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[   92.649607] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[   92.649612] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.649616] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[   92.649620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[   92.649625] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.650171] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 01
[   92.651021] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[   92.654890] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   92.654895] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   92.654899] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[   92.654904] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[   92.654908] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   92.655442] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[   92.655457] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[   92.671221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[   92.671225] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[   92.671258] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671262] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671265] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671268] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D000000008fd8657b type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[   92.671272] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671275] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671278] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671281] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671284] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   92.671287] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[   92.671317] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   92.671343] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[   92.671345] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[   92.671347] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[   92.671348] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[   92.671350] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[   92.671351] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[   92.671353] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[   92.671354] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[   92.671356] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[   92.671357] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[   92.671359] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[   92.671360] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[   92.671362] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[   92.671364] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[   92.673393] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   92.673440] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673442] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673444] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673447] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673449] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673450] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673451] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673453] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673454] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.673464] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   92.673467] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   92.673470] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.673472] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   92.673475] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   92.673478] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   92.673482] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[   92.726951] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[   92.726966] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   92.726971] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   92.726983] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   92.754910] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   92.754931] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   92.754937] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   92.754943] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   92.754977] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   92.754982] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   92.755241] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   92.755249] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   92.755255] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   92.755261] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   92.755266] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   92.755271] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   92.755283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   92.755290] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   92.755295] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   92.755345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.755374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.755578] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.755593] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   92.755598] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.755720] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.755736] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   92.755742] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.755842] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.755854] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   92.755857] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.755950] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.755960] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756153] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756254] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756264] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756355] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756365] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756456] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756465] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756562] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756572] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756660] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756670] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.756762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756774] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   92.756862] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756873] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   92.756960] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.756972] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[   92.757049] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757136] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757144] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757232] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757243] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757316] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757323] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757396] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757403] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757477] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757484] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757559] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757567] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757641] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757649] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757728] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757735] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757810] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757818] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757892] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757899] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.757986] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.757997] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[   92.758084] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758095] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[   92.758182] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758194] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[   92.758280] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758291] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   92.758378] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758389] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   92.758475] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758487] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[   92.758573] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758585] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[   92.758656] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758662] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   92.758733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758740] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   92.758812] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758820] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   92.758905] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.758917] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   92.759003] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   92.759100] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759112] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   92.759198] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759209] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   92.759282] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759290] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[   92.759360] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759366] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   92.759437] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759444] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   92.759529] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.759611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759618] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.759688] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759694] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.759764] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759771] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.759856] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.759868] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[   92.759942] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[   92.759946] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[   92.759951] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   92.759955] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   92.759960] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[   92.759963] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.759968] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.759972] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   92.759976] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.759979] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.759983] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   92.759987] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   92.759991] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   92.759995] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[   92.759999] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[   92.760003] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[   92.760007] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   92.760011] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   92.760015] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[   92.760019] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   92.760023] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   92.760027] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[   92.760031] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   92.760035] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   92.760039] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[   92.760043] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   92.760047] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   92.760051] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[   92.760055] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[   92.760059] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[   92.760063] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   92.760067] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   92.760071] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[   92.760075] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[   92.760079] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   92.760083] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   92.760087] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[   92.760091] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[   92.760095] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[   92.760099] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[   92.760103] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[   92.760107] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[   92.760111] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[   92.760115] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[   92.760119] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[   92.760123] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[   92.760127] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   92.760131] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   92.760135] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[   92.760139] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   92.760143] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   92.760148] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   92.760151] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   92.760155] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   92.760158] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   92.760162] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   92.760165] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   92.760169] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   92.760173] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   92.760176] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   92.760178] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[   92.760181] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   92.760183] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   92.760186] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   92.760188] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   92.760193] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   92.760197] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[   92.760200] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   92.760205] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[   92.760279] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   92.760330] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760334] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760335] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760341] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760343] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760345] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760347] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760349] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760350] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.760383] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   92.760394] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   92.760397] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.760401] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   92.760404] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   92.760408] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   92.788435] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   92.788452] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[   92.788459] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   92.808657] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   92.808678] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   92.808703] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   92.808717] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   92.808725] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   92.808729] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   92.808734] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   92.808739] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   92.808743] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   92.808940] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   92.808946] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   92.808951] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   92.808954] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   92.808958] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   92.808962] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   92.808969] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   92.808976] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   92.808980] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   92.809017] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809037] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809212] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809223] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   92.809226] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809325] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809335] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   92.809338] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809438] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809449] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   92.809452] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809545] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809646] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809655] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809746] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809756] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809857] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.809947] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.809957] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.810047] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810057] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.810147] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810157] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.810246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810256] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   92.810345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810357] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   92.810444] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810455] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   92.810542] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810553] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[   92.810631] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810639] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.810717] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810725] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.810812] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810824] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.810897] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810903] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.810976] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.810983] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.811057] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811064] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.811139] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811146] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.811221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811228] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.811303] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811310] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.811384] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811392] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.811466] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811473] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   92.811559] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811571] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[   92.811657] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811668] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[   92.811755] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811767] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[   92.811853] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   92.811951] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.811962] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   92.812048] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812059] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[   92.812151] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[   92.812239] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   92.812322] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812329] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   92.812407] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812414] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   92.812505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812517] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   92.812608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   92.812710] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812721] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   92.812806] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812818] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   92.812890] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812897] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[   92.812968] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.812974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   92.813045] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.813051] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   92.813137] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.813148] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.813218] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.813225] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.813295] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.813301] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.813371] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.813377] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   92.813462] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   92.813474] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[   92.813549] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[   92.813553] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[   92.813558] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   92.813562] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   92.813566] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[   92.813570] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.813574] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.813578] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   92.813582] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.813586] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   92.813590] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   92.813594] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   92.813598] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   92.813602] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[   92.813606] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[   92.813610] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[   92.813614] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   92.813618] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   92.813622] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[   92.813626] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   92.813630] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   92.813634] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[   92.813638] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   92.813642] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   92.813646] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[   92.813650] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   92.813654] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   92.813658] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[   92.813662] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[   92.813666] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[   92.813670] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   92.813674] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   92.813678] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[   92.813683] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[   92.813687] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   92.813691] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   92.813695] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[   92.813699] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[   92.813703] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[   92.813707] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[   92.813711] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[   92.813715] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[   92.813719] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[   92.813723] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[   92.813727] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[   92.813731] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[   92.813735] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   92.813739] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   92.813743] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[   92.813747] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   92.838388] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   92.838422] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   92.838428] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   92.838434] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   92.838439] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   92.838444] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   92.838449] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   92.838454] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   92.838460] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   92.838463] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   92.838467] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[   92.838470] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   92.838474] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   92.838477] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   92.838480] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   92.838490] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   92.838503] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[   92.838507] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   92.838514] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[   92.838643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   92.838766] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838771] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838773] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838781] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838783] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838786] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838788] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838790] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838792] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.838830] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   92.838836] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   92.838841] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   92.838846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   92.838850] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   92.838855] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   92.871677] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   94.705208] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   94.705232] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[   97.644031] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[   97.644052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[   97.644058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[   97.644064] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[   97.650136] PM: resume devices took 6.290 seconds
[   97.650455] OOM killer enabled.
[   97.650457] Restarting tasks: Starting
[   97.650719] Restarting tasks: Done
[   97.650730] efivarfs: resyncing variable state
[   97.650809] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   97.650977] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   97.654218] efivarfs: finished resyncing variable state
[   97.654230] PM: suspend exit
[   97.665015] btusb 1-9:1.2: failed to enumerate endpoints
[   97.671698] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   97.671816] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671821] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671823] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671827] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671829] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671830] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671832] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671834] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671835] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.671853] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   97.671858] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   97.671861] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   97.671864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   97.671867] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   97.671871] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   97.677219] Bluetooth: hci0: Loading BT firmware: mediatek/mt7925/BT_RA=
M_CODE_MT7925_1_1_hdr.bin
[   97.677224] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build T=
ime: 20261016233221
[   97.704935] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   97.755005] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   97.755080] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755084] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755085] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755088] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755090] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755092] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755093] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755095] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755097] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   97.755113] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   97.755116] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   97.755120] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   97.755122] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   97.755125] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   97.755128] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   97.788508] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   99.504978] Bluetooth: hci0: Device setup in 1796830 usecs
[   99.504986] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection =
command is advertised, but not supported.
[   99.674727] Bluetooth: hci0: AOSP extensions version v1.00
[   99.674735] Bluetooth: hci0: AOSP quality report is supported
[   99.674959] Bluetooth: MGMT ver 1.23
[  107.175079] PM: suspend entry (deep)
[  107.196138] Filesystems sync: 0.021 seconds
[  107.201382] Freezing user space processes
[  107.202538] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[  107.202541] OOM killer disabled.
[  107.202543] Freezing remaining freezable tasks
[  107.203643] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[  107.203661] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[  107.205208] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  107.205538] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[  107.205551] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[  107.208519] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  107.208529] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000d601f14e
[  107.208540] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.208643] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  107.208666] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  107.208720] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  107.208724] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  107.208727] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  107.208730] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  107.208734] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  107.208744] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  107.208751] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  107.216715] queueing ieee80211 work while going to suspend
[  107.222127] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[  107.222141] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  107.222145] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  107.222158] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  107.238796] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[  107.238808] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[  107.239119] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  107.264688] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  107.264976] ata2.00: Entering standby power mode
[  107.305289] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  107.305322] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  107.306020] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[  107.306621] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[  107.306645] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  107.306651] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000394a1b74) mode(1)
[  107.306659] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  107.306663] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  107.306666] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  107.307401] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  107.307412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  107.307418] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  107.307422] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  107.307425] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  107.307432] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  107.307490] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  107.315992] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  107.326238] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  107.345239] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  107.375468] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  108.619894] PM: suspend devices took 1.420 seconds
[  108.820031] thunderbolt 0000:71:00.0: suspending...
[  108.820036] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  108.820897] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[  108.821525] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  108.821588] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[  108.822009] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[  108.822514] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[  108.822925] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[  108.822930] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  108.823162] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  108.823295] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  108.823350] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[  108.823481] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 18
[  108.823484] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 1
[  108.823486] thunderbolt 0000:71:00.0: 0:1: credits: released DP: 2
[  108.823493] thunderbolt 0000:71:00.0: 0: suspending switch
[  108.823496] thunderbolt 0000:71:00.0: 1: suspending switch
[  108.823498] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  108.824161] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  108.825258] thunderbolt 0000:71:00.0: suspend finished
[  108.825260] thunderbolt 0000:71:00.0: stopping RX ring 0
[  108.825265] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  108.825282] thunderbolt 0000:71:00.0: stopping TX ring 0
[  108.825287] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  108.825299] thunderbolt 0000:71:00.0: control channel stopped
[  109.012417] ACPI: PM: Preparing to enter system sleep state S3
[  109.264914] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  109.322799] ACPI: PM: Saving platform NVS memory
[  109.323279] Disabling non-boot CPUs ...
[  109.325411] smpboot: CPU 15 is now offline
[  109.327560] smpboot: CPU 14 is now offline
[  109.329560] smpboot: CPU 13 is now offline
[  109.331546] smpboot: CPU 12 is now offline
[  109.333375] smpboot: CPU 11 is now offline
[  109.335255] smpboot: CPU 10 is now offline
[  109.337148] smpboot: CPU 9 is now offline
[  109.339161] smpboot: CPU 8 is now offline
[  109.339519] Spectre V2 : Update user space SMT mitigation: STIBP off
[  109.341020] smpboot: CPU 7 is now offline
[  109.342810] smpboot: CPU 6 is now offline
[  109.344943] smpboot: CPU 5 is now offline
[  109.346777] smpboot: CPU 4 is now offline
[  109.348635] smpboot: CPU 3 is now offline
[  109.350478] smpboot: CPU 2 is now offline
[  109.352384] smpboot: CPU 1 is now offline
[  109.353434] ACPI: PM: Low-level resume complete
[  109.353463] ACPI: PM: Restoring platform NVS memory
[  109.432291] AMD-Vi: Virtual APIC enabled
[  109.533830] AMD-Vi: Virtual APIC enabled
[  109.533877] LVT offset 0 assigned for vector 0x400
[  109.534444] Enabling non-boot CPUs ...
[  109.534472] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  109.537931] CPU1 is up
[  109.537952] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  109.540639] CPU2 is up
[  109.540656] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  109.543344] CPU3 is up
[  109.543361] smpboot: Booting Node 0 Processor 4 APIC 0x8
[  109.546171] CPU4 is up
[  109.546188] smpboot: Booting Node 0 Processor 5 APIC 0xa
[  109.548934] CPU5 is up
[  109.548951] smpboot: Booting Node 0 Processor 6 APIC 0xc
[  109.551652] CPU6 is up
[  109.551669] smpboot: Booting Node 0 Processor 7 APIC 0xe
[  109.554505] CPU7 is up
[  109.554521] smpboot: Booting Node 0 Processor 8 APIC 0x1
[  109.557377] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[  109.557408] CPU8 is up
[  109.557430] smpboot: Booting Node 0 Processor 9 APIC 0x3
[  109.559556] Spurious APIC interrupt (vector 0xFF) on CPU#9, should neve=
r happen.
[  109.560158] CPU9 is up
[  109.560175] smpboot: Booting Node 0 Processor 10 APIC 0x5
[  109.562305] Spurious APIC interrupt (vector 0xFF) on CPU#10, should nev=
er happen.
[  109.563037] CPU10 is up
[  109.563059] smpboot: Booting Node 0 Processor 11 APIC 0x7
[  109.565188] Spurious APIC interrupt (vector 0xFF) on CPU#11, should nev=
er happen.
[  109.565823] CPU11 is up
[  109.565840] smpboot: Booting Node 0 Processor 12 APIC 0x9
[  109.567974] Spurious APIC interrupt (vector 0xFF) on CPU#12, should nev=
er happen.
[  109.568598] CPU12 is up
[  109.568614] smpboot: Booting Node 0 Processor 13 APIC 0xb
[  109.570745] Spurious APIC interrupt (vector 0xFF) on CPU#13, should nev=
er happen.
[  109.571515] CPU13 is up
[  109.571534] smpboot: Booting Node 0 Processor 14 APIC 0xd
[  109.573667] Spurious APIC interrupt (vector 0xFF) on CPU#14, should nev=
er happen.
[  109.574333] CPU14 is up
[  109.574350] smpboot: Booting Node 0 Processor 15 APIC 0xf
[  109.576481] Spurious APIC interrupt (vector 0xFF) on CPU#15, should nev=
er happen.
[  109.577145] CPU15 is up
[  109.578877] ACPI: PM: Waking up from system sleep state S3
[  109.986862] thunderbolt 0000:71:00.0: control channel starting...
[  109.986867] thunderbolt 0000:71:00.0: starting TX ring 0
[  109.986877] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  109.986881] thunderbolt 0000:71:00.0: starting RX ring 0
[  109.986888] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  109.986897] thunderbolt 0000:71:00.0: resuming...
[  109.986900] thunderbolt 0000:71:00.0: 0: resuming switch
[  109.986902] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[  109.987017] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  109.987910] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  109.988003] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  109.988779] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  109.988782] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  109.991250] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  109.991326] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  109.991406] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  109.991570] thunderbolt 0000:71:00.0: 1: resuming switch
[  109.991669] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[  109.991860] thunderbolt 0000:71:00.0: 1: link: USB4
[  109.991863] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  109.992086] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  109.992138] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[  109.992197] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  109.992201] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  109.992751] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[  109.995253] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  109.995353] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  109.995360] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  109.995674] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[  109.996259] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  109.996666] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  109.996920] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  109.998596] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  109.998690] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  109.999830] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  110.000703] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  110.000706] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  110.000709] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  110.000797] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x5008600=
0
[  110.000800] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000096e=
c
[  110.000802] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[  110.001166] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x9=
6ec5008
[  110.002037] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  110.002305] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  110.002308] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[  110.002442] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[  110.002570] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  110.003081] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  110.003495] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  110.003649] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  110.003652] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  110.003654] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  110.003657] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  110.003660] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  110.003663] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.003858] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  110.003861] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  110.003864] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  110.003866] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  110.003869] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  110.003871] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.003931] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  110.003934] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  110.004033] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  110.004035] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  110.004038] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  110.004041] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  110.004043] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  110.004046] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  110.004254] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  110.004256] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  110.004259] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  110.004261] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  110.004264] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  110.004266] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.004362] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  110.004536] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  110.004539] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[  110.004677] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[  110.004950] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  110.005106] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  110.005109] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[  110.005112] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  110.005115] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  110.005117] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  110.005120] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.005323] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  110.005325] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[  110.005328] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  110.005331] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  110.005333] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  110.005335] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.005397] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  110.005399] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  110.005504] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  110.005506] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[  110.005508] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  110.005510] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  110.005511] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  110.005513] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.005723] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  110.005724] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[  110.005726] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  110.005728] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  110.005729] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  110.005731] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.005823] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  110.006001] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[  110.116378] thunderbolt 0000:71:00.0: resume finished
[  110.116436] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[  110.116458] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  110.116482] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  110.116702] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  110.116709] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  110.116829] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  110.116927] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  110.117425] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  110.117430] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  110.117935] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  110.118373] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  110.118609] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  110.118664] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  110.118798] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  110.118851] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  110.118904] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  110.118911] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 18
[  110.118921] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 1
[  110.118924] thunderbolt 0000:71:00.0: 0:1: credits: allocated DP: 2
[  110.118926] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  110.119295] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  110.119298] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  110.119463] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  110.119466] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  110.119683] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  110.119686] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[  110.119689] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  110.119693] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  110.119695] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  110.119698] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  110.119913] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  110.119916] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[  110.119919] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  110.119922] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  110.119924] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  110.119927] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.119987] thunderbolt 0000:71:00.0: Video path activation complete
[  110.119990] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  110.120149] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  110.120151] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  110.120154] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  110.120157] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  110.120160] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[  110.120163] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  110.120383] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  110.120386] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[  110.120389] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  110.120391] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  110.120394] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  110.120396] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.120459] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  110.120461] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  110.120572] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  110.120574] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[  110.120577] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  110.120580] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  110.120582] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  110.120585] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  110.120810] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  110.120812] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[  110.120815] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  110.120818] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  110.120820] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  110.120822] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  110.120922] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  110.121312] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  110.121381] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  110.121384] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  110.146464] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.231356] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.293899] pci 0000:00:00.0: enhanced atomics disabled
[  110.295534] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  110.296119] nvme nvme0: D3 entry latency set to 10 seconds
[  110.296451] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[  110.296479] amdgpu 0000:72:00.0: PSP is resuming...
[  110.299288] xhci_hcd 0000:0c:00.0: xHC error in resume, USBSTS 0x401, R=
einit
[  110.299291] usb usb1: root hub lost power or was reset
[  110.299293] usb usb2: root hub lost power or was reset
[  110.300839] nvme nvme0: 16/0/0 default/read/poll queues
[  110.319581] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[  110.355794] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.431188] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.511140] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.591382] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.618031] ata3: SATA link down (SStatus 0 SControl 300)
[  110.618465] ata1: SATA link down (SStatus 0 SControl 300)
[  110.618542] ata4: SATA link down (SStatus 0 SControl 300)
[  110.670968] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.725952] usb 1-9: reset high-speed USB device number 3 using xhci_hc=
d
[  110.751079] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.775926] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  110.782612] sd 1:0:0:0: [sda] Starting disk
[  110.789314] ata2.00: configured for UDMA/133
[  110.831161] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.910948] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.954185] usb 1-6: WARN: invalid context state for evaluate context c=
ommand.
[  110.984753] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[  110.991011] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  110.992903] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[  110.992906] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[  110.992909] amdgpu 0000:72:00.0: SMU is resuming...
[  111.019054] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  111.027175] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[  111.027231] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[  111.028310] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  111.028318] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  111.028324] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  111.028954] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  111.029647] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  111.029650] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  111.029653] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  111.030246] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[  111.030609] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[  111.030626] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  111.030631] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  111.030635] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[  111.030641] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  111.030644] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  111.030647] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[  111.030652] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  111.030655] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  111.030657] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[  111.046996] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  111.047015] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  111.047023] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  111.047868] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  111.048565] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  111.048569] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  111.048571] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  111.049184] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  111.049906] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.051121] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.052335] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.053706] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.054918] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.056124] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.057349] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.058674] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.059898] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.061112] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.062331] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.063772] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.064984] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.066205] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.067633] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.068846] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.070063] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.071259] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  111.071412] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.072811] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.074115] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.075325] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.076616] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.077879] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.079285] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.080691] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.082044] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.083255] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.084618] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.085909] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.087221] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.088521] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.089727] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  111.089730] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  111.089734] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  111.090364] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  111.091093] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  111.091684] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  111.126908] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  111.126978] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  111.127163] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  111.127169] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  111.127413] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  111.127732] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  111.127806] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  111.127866] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  111.128091] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  111.128093] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/18720 Mb/s
[  111.128462] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  111.128720] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  111.129072] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  111.129155] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  111.129158] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  111.129160] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  111.129238] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  111.129240] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  111.129811] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  111.130573] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  111.131264] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  111.131267] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  111.131875] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  111.132616] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  111.133246] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  111.133848] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  111.134704] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  111.134709] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  111.134713] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  111.134716] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  111.135441] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  111.136064] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  111.136671] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  111.137440] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  111.138255] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  111.138949] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  111.139652] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  111.140247] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  111.140842] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  111.141479] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  111.141794] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  111.141799] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  111.142140] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  111.142735] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  111.142738] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  111.146270] usb 1-6: reset full-speed USB device number 2 using xhci_hc=
d
[  111.179217] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  111.179223] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  111.179227] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  111.179231] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  111.179235] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  111.179238] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  111.179247] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  111.179250] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  111.179850] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  111.180465] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  111.181044] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  111.181048] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  111.181051] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  111.181053] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  111.181056] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  111.181059] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  111.181062] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000798072ae is now Connected prev_sink=3D000000008=
fd8657b edid same=3D1
[  111.182847] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  111.182854] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  111.186525] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  111.212074] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  111.212847] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  111.212852] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  111.213438] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  111.213443] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  111.213740] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  111.214475] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  111.215247] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  111.215835] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  111.219103] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  111.219414] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  111.219725] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  111.220036] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  111.225540] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  111.258460] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  111.262593] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  111.279895] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  111.282205] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  111.298788] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  111.299116] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  111.316917] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  111.316936] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  111.319100] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  111.319705] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  111.319712] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  111.320185] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[  111.320191] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000798072ae
[  111.320206] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  111.320213] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  111.320217] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  111.320221] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  111.320225] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  111.320229] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  111.320858] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  111.320864] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  111.320868] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  111.320871] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  111.320875] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  111.320878] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  111.320882] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  111.320887] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  111.320891] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  111.320894] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  111.320898] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  111.320932] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.320946] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.320950] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  111.320954] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  111.320957] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[  111.320971] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.320984] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.320987] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  111.320990] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  111.320993] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[  111.321006] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.321019] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.321022] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  111.321025] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  111.321027] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[  111.321040] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.321053] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  111.321056] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  111.321059] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  111.321062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[  111.321178] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.321201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.321418] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.321427] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  111.321448] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000f75fe465
[  111.321484] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321487] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321489] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321498] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321500] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321502] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321504] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321505] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321507] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.321515] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  111.321521] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00005b8d16ca: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  111.321527] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  111.321530] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  111.321532] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  111.321535] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  111.321682] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  111.321710] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  111.321717] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[  111.321721] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[  111.321726] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[  111.321765] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  111.321770] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[  111.321792] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[  111.321795] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[  111.321817] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[  111.321820] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[  111.321842] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[  111.321845] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[  111.322112] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[  111.322118] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[  111.322124] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[  111.322720] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  111.322724] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  111.347415] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000db32d367) mode(1)
[  111.363140] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  111.364163] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  111.364903] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  111.365639] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  111.369250] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  111.371452] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  111.372308] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  111.372312] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  111.372917] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  111.372921] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  111.373524] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  111.373528] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  111.373951] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  111.374821] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  111.375426] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  111.376031] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  111.379311] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  111.379622] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  111.379933] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  111.380242] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  111.385530] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  111.419009] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  111.422619] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  111.440073] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  111.442841] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  111.459360] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  111.459679] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  111.476777] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  111.476797] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  111.476816] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  111.477667] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  111.477968] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  111.477974] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  111.477980] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  111.479431] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  111.479438] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  111.479442] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  111.479447] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  111.479452] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  111.479499] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  111.480950] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  111.480956] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[  111.480961] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  111.480964] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.480967] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[  111.480970] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  111.480974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.480977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[  111.480980] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  111.480983] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.480986] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  111.480989] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  111.480992] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.480995] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  111.480999] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  111.481002] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  111.481006] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[  111.481009] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  111.481012] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.481015] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[  111.481018] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  111.481021] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.481024] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[  111.481027] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  111.481030] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.481033] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[  111.481036] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  111.481039] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.481714] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  111.500237] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  111.500253] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  111.500258] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  111.500264] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  111.500269] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  111.500808] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  111.500823] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  111.514255] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  111.514260] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  111.514292] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514296] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514300] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514303] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D00000000798072ae type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[  111.514307] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514310] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514313] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514316] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514319] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  111.514322] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[  111.514356] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  111.514383] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[  111.514385] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[  111.514387] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[  111.514389] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[  111.514390] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[  111.514392] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[  111.514393] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[  111.514395] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[  111.514396] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[  111.514398] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[  111.514399] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  111.514401] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[  111.514403] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[  111.514404] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[  111.516355] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  111.516419] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516422] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516424] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516429] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516431] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516433] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516434] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516436] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516437] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.516454] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  111.516458] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  111.516461] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.516464] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  111.516467] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  111.516470] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.516476] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  111.570103] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[  111.570118] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  111.570123] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  111.570136] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  111.597980] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  111.598005] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  111.598011] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  111.598018] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  111.598027] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  111.598033] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  111.598291] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  111.598299] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  111.598305] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  111.598310] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  111.598315] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  111.598320] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  111.598337] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  111.598346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  111.598351] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  111.598400] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.598431] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.598638] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.598653] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.598658] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.598786] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.598802] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.598806] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.598930] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.598946] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.598950] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599064] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599078] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.599082] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599195] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599209] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.599213] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599327] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599341] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.599345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599445] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599455] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599544] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599641] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599651] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599743] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599753] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599841] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599850] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.599937] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.599948] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  111.600033] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600044] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  111.600127] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600139] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  111.600213] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600296] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600305] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600389] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600400] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600470] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600477] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600547] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600553] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600625] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600633] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600705] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600713] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600785] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600871] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.600943] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.600950] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.601022] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601030] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.601113] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601124] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  111.601208] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601219] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  111.601303] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601314] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  111.601398] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601409] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  111.601493] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601504] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  111.601588] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  111.601682] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601694] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  111.601762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601769] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  111.601837] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601844] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  111.601914] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.601921] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  111.602004] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602016] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  111.602099] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602110] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  111.602192] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  111.602287] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602298] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  111.602369] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602376] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  111.602444] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602451] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  111.602519] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602525] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  111.602608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.602688] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602694] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.602762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602768] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.602836] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602842] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.602924] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.602936] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  111.603014] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  111.603018] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  111.603023] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  111.603027] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  111.603031] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  111.603035] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.603039] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.603042] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  111.603046] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.603050] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.603054] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  111.603058] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  111.603062] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  111.603066] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  111.603069] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  111.603073] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  111.603077] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  111.603081] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  111.603085] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  111.603089] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  111.603093] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  111.603096] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  111.603100] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  111.603104] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  111.603108] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  111.603112] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  111.603116] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  111.603119] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  111.603123] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  111.603127] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  111.603131] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  111.603135] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  111.603139] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  111.603143] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  111.603147] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  111.603151] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  111.603154] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  111.603158] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  111.603162] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  111.603166] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  111.603170] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  111.603174] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  111.603177] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  111.603181] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  111.603185] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  111.603189] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  111.603193] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  111.603197] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  111.603201] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  111.603205] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  111.603209] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  111.603213] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  111.603216] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  111.603220] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  111.603223] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  111.603226] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  111.603230] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  111.603233] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  111.603238] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  111.603240] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  111.603242] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  111.603245] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  111.603247] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  111.603249] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  111.603252] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  111.603258] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  111.603262] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  111.603266] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  111.603270] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  111.603354] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  111.603405] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603409] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603410] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603416] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603418] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603420] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603422] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603423] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603425] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.603505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  111.603515] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  111.603519] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.603522] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  111.603525] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.603529] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.631281] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  111.631297] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[  111.631304] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  111.651471] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  111.651486] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  111.651502] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  111.651515] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  111.651527] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  111.651532] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  111.651537] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  111.651542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  111.651547] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  111.651747] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  111.651754] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  111.651758] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  111.651762] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  111.651766] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  111.651769] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  111.651777] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  111.651784] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  111.651787] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  111.651825] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.651845] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652021] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652031] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.652034] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652137] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652149] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.652152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652256] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652269] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.652272] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652362] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652372] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.652375] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652465] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652474] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.652477] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652567] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652576] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  111.652579] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652668] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652678] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652772] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652782] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652871] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652881] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.652968] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.652978] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.653059] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653068] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  111.653152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  111.653247] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653259] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  111.653343] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653354] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  111.653429] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653437] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.653512] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653520] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.653605] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653617] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.653687] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653694] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.653765] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653771] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.653843] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653851] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.653923] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.653931] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.654003] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654011] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.654083] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654091] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.654164] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654171] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.654243] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654251] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  111.654335] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  111.654429] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654440] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  111.654524] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654535] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  111.654630] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654641] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  111.654730] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654741] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  111.654829] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654840] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  111.654929] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.654940] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  111.655014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  111.655093] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655099] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  111.655169] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655176] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  111.655258] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655269] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  111.655352] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655363] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  111.655445] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655457] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  111.655539] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655550] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  111.655620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655627] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  111.655695] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655702] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  111.655770] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655776] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  111.655870] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655881] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.655947] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.655953] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.656018] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.656025] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.656092] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.656099] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  111.656181] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  111.656192] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  111.656265] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  111.656269] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  111.656274] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  111.656278] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  111.656282] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  111.656286] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.656290] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.656294] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  111.656298] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.656302] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  111.656306] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  111.656310] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  111.656314] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  111.656318] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  111.656322] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  111.656326] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  111.656330] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  111.656334] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  111.656338] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  111.656342] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  111.656346] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  111.656350] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  111.656354] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  111.656359] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  111.656363] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  111.656367] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  111.656371] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  111.656375] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  111.656379] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  111.656383] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  111.656387] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  111.656391] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  111.656395] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  111.656399] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  111.656403] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  111.656407] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  111.656411] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  111.656415] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  111.656419] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  111.656423] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  111.656427] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  111.656431] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  111.656435] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  111.656439] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  111.656443] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  111.656447] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  111.656451] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  111.656455] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  111.656459] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  111.656463] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  111.681422] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  111.681455] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  111.681462] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  111.681467] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  111.681472] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  111.681477] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  111.681482] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  111.681487] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  111.681493] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  111.681497] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  111.681501] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  111.681504] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  111.681507] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  111.681510] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  111.681514] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  111.681524] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  111.681537] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  111.681541] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  111.681547] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  111.681665] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  111.681789] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681793] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681796] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681803] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681806] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681808] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681810] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681812] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681815] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.681852] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  111.681858] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  111.681863] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.681868] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  111.681872] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.681877] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.714838] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  111.951798] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  111.952725] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[  113.526111] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  113.526131] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  116.574500] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  116.574517] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[  116.574521] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[  116.574525] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[  116.580134] PM: resume devices took 6.290 seconds
[  116.580578] OOM killer enabled.
[  116.580581] Restarting tasks: Starting
[  116.580980] Restarting tasks: Done
[  116.580990] efivarfs: resyncing variable state
[  116.581217] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  116.581387] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  116.584424] efivarfs: finished resyncing variable state
[  116.584437] PM: suspend exit
[  116.594664] btusb 1-9:1.2: failed to enumerate endpoints
[  116.606318] Bluetooth: hci0: Loading BT firmware: mediatek/mt7925/BT_RA=
M_CODE_MT7925_1_1_hdr.bin
[  116.606324] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build T=
ime: 20261016233221
[  116.631376] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  116.631467] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631472] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631476] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631481] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631484] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631487] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631490] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631493] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631496] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.631519] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  116.631525] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  116.631531] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  116.631536] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  116.631541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  116.631546] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  116.655829] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[  116.655853] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[  116.655872] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[  116.655890] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[  116.655907] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[  116.655925] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[  116.655942] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[  116.655960] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[  116.655977] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[  116.655995] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[  116.656012] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[  116.656347] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[  116.664666] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  116.672377] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  116.672437] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672440] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672443] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672446] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672448] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672450] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672452] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672454] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672456] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.672473] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  116.672477] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  116.672481] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  116.672484] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  116.672488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  116.672491] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  116.695770] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[  116.696512] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[  116.696631] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10bf10000 size 0x2000
[  116.696666] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10bf12000 size 0x2000
[  116.696688] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10bf14000 size 0x2000
[  116.696707] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10bf16000 size 0x2000
[  116.696726] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[  116.696745] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Res=
ume done ret 0
[  116.698013] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  118.435068] Bluetooth: hci0: Device setup in 1797266 usecs
[  118.435077] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection =
command is advertised, but not supported.
[  118.605346] Bluetooth: hci0: AOSP extensions version v1.00
[  118.605354] Bluetooth: hci0: AOSP quality report is supported
[  118.605560] Bluetooth: MGMT ver 1.23
[  122.086094] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[  122.146114] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[  122.165906] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[  128.654835] r8169 0000:05:00.0 enp5s0: Link is Down
[  131.041807] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  131.041830] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  140.917036] r8169 0000:05:00.0 enp5s0: Link is Down
[  143.211215] PM: suspend entry (deep)
[  143.231691] Filesystems sync: 0.020 seconds
[  143.237343] Freezing user space processes
[  143.238507] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[  143.238510] OOM killer disabled.
[  143.238512] Freezing remaining freezable tasks
[  143.239598] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[  143.239614] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[  143.241225] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  143.249699] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[  143.249711] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[  143.251083] queueing ieee80211 work while going to suspend
[  143.254841] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  143.254853] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000768ed503
[  143.254865] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  143.254962] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  143.254984] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  143.255040] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  143.255044] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  143.255047] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  143.255050] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  143.255054] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  143.255064] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  143.255071] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  143.266312] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 4ms in mpc2_assert_idle_mpcc line:475
[  143.266337] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  143.266341] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  143.266354] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  143.275137] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  143.275806] ata2.00: Entering standby power mode
[  143.282979] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[  143.282993] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[  143.283064] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  143.337381] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  143.337646] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  143.345908] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  143.345924] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  143.346612] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[  143.347285] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[  143.347305] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  143.347310] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000c4b98adb) mode(1)
[  143.347315] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  143.347319] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  143.347321] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  143.348270] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  143.348277] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  143.348282] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  143.348286] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  143.348289] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  143.348294] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  143.348325] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  143.355561] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  143.375604] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  144.442662] PM: suspend devices took 1.200 seconds
[  144.662983] thunderbolt 0000:71:00.0: suspending...
[  144.662988] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  144.663667] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[  144.664219] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  144.664280] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[  144.664695] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[  144.665206] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[  144.665618] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[  144.665623] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  144.665854] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  144.665984] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  144.666038] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[  144.666168] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 18
[  144.666171] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 1
[  144.666173] thunderbolt 0000:71:00.0: 0:1: credits: released DP: 2
[  144.666181] thunderbolt 0000:71:00.0: 0: suspending switch
[  144.666183] thunderbolt 0000:71:00.0: 1: suspending switch
[  144.666186] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  144.666826] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  144.668036] thunderbolt 0000:71:00.0: suspend finished
[  144.668038] thunderbolt 0000:71:00.0: stopping RX ring 0
[  144.668043] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  144.668060] thunderbolt 0000:71:00.0: stopping TX ring 0
[  144.668065] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  144.668077] thunderbolt 0000:71:00.0: control channel stopped
[  144.868249] ACPI: PM: Preparing to enter system sleep state S3
[  145.178139] ACPI: PM: Saving platform NVS memory
[  145.178352] Disabling non-boot CPUs ...
[  145.178354] Wakeup pending. Abort CPU freeze
[  145.178355] Non-boot CPUs are not disabled
[  145.178372] ACPI: PM: Waking up from system sleep state S3
[  145.285255] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  145.637987] thunderbolt 0000:71:00.0: control channel starting...
[  145.637993] thunderbolt 0000:71:00.0: starting TX ring 0
[  145.638002] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  145.638006] thunderbolt 0000:71:00.0: starting RX ring 0
[  145.638014] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  145.638023] thunderbolt 0000:71:00.0: resuming...
[  145.638025] thunderbolt 0000:71:00.0: 0: resuming switch
[  145.638028] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[  145.638403] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  145.638522] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  145.638528] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  145.640722] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  145.640797] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  145.640874] thunderbolt 0000:71:00.0: 0:1: is connected, link is not up=
 (state: 1), retrying...
[  145.678938] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  145.679930] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  145.745367] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  145.745709] thunderbolt 0000:71:00.0: 1: resuming switch
[  145.745838] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[  145.746046] thunderbolt 0000:71:00.0: 1: link: USB4
[  145.746049] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  145.746275] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  145.746332] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[  145.746391] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  145.746396] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  145.746981] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[  145.747900] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  145.748703] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[  145.751256] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  145.751366] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  145.751374] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  145.751711] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[  145.752313] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  145.752726] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  145.753001] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  145.754240] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[  145.754781] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  145.756109] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  145.756841] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  145.756844] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  145.756846] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  145.756934] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x9405c00=
0
[  145.756937] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x00003b6=
2
[  145.756939] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[  145.757295] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x3=
b629405
[  145.758160] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  145.758422] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  145.758424] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[  145.758556] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[  145.758687] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  145.759194] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  145.759604] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  145.759755] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  145.759757] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  145.759759] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  145.759761] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  145.759763] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  145.759764] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.759959] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  145.759960] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  145.759962] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  145.759964] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  145.759966] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  145.759967] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.760046] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  145.760048] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  145.760149] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  145.760151] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  145.760153] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  145.760155] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  145.760156] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  145.760158] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  145.760365] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  145.760367] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  145.760368] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  145.760370] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  145.760372] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  145.760373] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.760466] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  145.760620] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  145.760622] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[  145.760758] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[  145.761009] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  145.761174] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  145.761176] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[  145.761178] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  145.761180] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  145.761181] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  145.761183] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.761381] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  145.761383] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[  145.761385] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  145.761387] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  145.761388] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  145.761390] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.761447] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  145.761448] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  145.761550] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  145.761552] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[  145.761554] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  145.761555] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  145.761557] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  145.761559] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.761765] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  145.761766] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[  145.761768] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  145.761770] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  145.761771] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  145.761773] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.761865] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  145.762011] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[  145.865243] thunderbolt 0000:71:00.0: resume finished
[  145.865298] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[  145.865322] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  145.865422] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  145.865428] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  145.865506] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  145.865563] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  145.866180] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  145.866186] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  145.866808] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  145.867251] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  145.867498] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  145.867556] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  145.867693] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  145.867750] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  145.867803] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  145.867812] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 18
[  145.867817] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 1
[  145.867821] thunderbolt 0000:71:00.0: 0:1: credits: allocated DP: 2
[  145.867824] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  145.868212] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  145.868216] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  145.868393] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  145.868397] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  145.868620] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  145.868623] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[  145.868626] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  145.868629] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  145.868632] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  145.868635] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  145.868854] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  145.868857] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[  145.868859] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  145.868862] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  145.868865] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  145.868868] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.868932] thunderbolt 0000:71:00.0: Video path activation complete
[  145.868935] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  145.869107] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  145.869109] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  145.869111] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  145.869113] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  145.869114] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[  145.869116] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  145.869319] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  145.869321] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[  145.869323] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  145.869325] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  145.869326] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  145.869328] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.869388] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  145.869389] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  145.869501] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  145.869503] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[  145.869505] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  145.869507] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  145.869508] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  145.869510] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  145.869723] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  145.869725] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[  145.869727] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  145.869729] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  145.869730] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  145.869732] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  145.869828] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  145.870216] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  145.870276] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  145.870279] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  145.870287] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[  145.870293] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[  145.870298] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  145.895385] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  145.980353] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.060477] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.062510] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  146.062516] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  146.065963] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[  146.065995] amdgpu 0000:72:00.0: PSP is resuming...
[  146.075207] nvme nvme0: D3 entry latency set to 10 seconds
[  146.078354] nvme nvme0: 16/0/0 default/read/poll queues
[  146.090082] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[  146.140139] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.220234] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.295077] usb 3-1.4.5: reset high-speed USB device number 8 using xhc=
i_hcd
[  146.300311] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.380615] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.396959] ata1: SATA link down (SStatus 0 SControl 300)
[  146.397363] ata4: SATA link down (SStatus 0 SControl 300)
[  146.397415] ata3: SATA link down (SStatus 0 SControl 300)
[  146.460234] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.485400] usb 3-1.4.3.4: reset high-speed USB device number 9 using x=
hci_hcd
[  146.540230] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.555049] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  146.561609] sd 1:0:0:0: [sda] Starting disk
[  146.568151] ata2.00: configured for UDMA/133
[  146.568218] ata2.00: Entering active power mode
[  146.620098] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.700093] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.780132] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.860061] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.882055] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[  146.890516] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[  146.890519] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[  146.890522] amdgpu 0000:72:00.0: SMU is resuming...
[  146.915082] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  146.922388] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[  146.922413] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[  146.923254] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  146.923263] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  146.923268] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  146.923893] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  146.924584] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  146.924588] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  146.924590] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  146.925186] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[  146.925210] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  146.925218] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[  146.925222] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[  146.925227] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[  146.925266] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  146.925272] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[  146.925295] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[  146.925299] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[  146.925321] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[  146.925324] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[  146.925345] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[  146.925348] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[  146.925684] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[  146.925701] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  146.925706] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  146.925710] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[  146.925716] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  146.925719] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  146.925722] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[  146.925727] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  146.925730] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  146.925733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[  146.926546] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  146.926551] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  146.926554] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  146.927182] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  146.927874] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  146.927879] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  146.927882] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  146.928492] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  146.929099] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.930317] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.931526] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.932745] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.933966] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.935182] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.936401] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.937621] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.938830] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.940049] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.940284] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  146.941269] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.942488] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.943707] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.944927] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.946146] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.947365] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.948584] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.949804] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.951023] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.952242] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.953461] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.954676] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.955883] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.957089] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.958296] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.959502] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.960709] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.961915] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.963121] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.964328] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.965534] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.966740] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  146.966745] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  146.966749] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  146.967384] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  146.968111] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  146.968710] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  147.006153] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  147.006221] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  147.006359] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  147.006364] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  147.006567] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  147.006837] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  147.006882] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  147.007093] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 1e c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  147.007132] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[  147.007135] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/10080 Mb/s
[  147.007686] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  147.007701] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  147.008076] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  147.008080] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  147.008082] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  147.008150] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  147.008153] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  147.008286] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  147.009019] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  147.009614] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  147.010205] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  147.010209] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  147.010806] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  147.011536] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  147.012170] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  147.012769] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  147.013622] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  147.013625] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  147.013628] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  147.013631] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  147.014224] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  147.014823] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  147.015437] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  147.016028] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  147.016619] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  147.017210] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  147.017804] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  147.018405] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  147.019004] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  147.019602] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  147.019916] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  147.019921] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  147.020260] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  147.020859] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  147.020864] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  147.052111] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  147.052117] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  147.052121] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  147.052125] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  147.052129] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  147.052132] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  147.052142] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  147.052145] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  147.052740] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  147.053376] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  147.053972] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  147.053976] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  147.053979] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  147.053981] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  147.053984] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  147.053988] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  147.053991] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000b6cb327b is now Connected prev_sink=3D000000007=
98072ae edid same=3D1
[  147.056805] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  147.056812] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  147.060045] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  147.062164] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  147.062769] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  147.062773] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  147.063367] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  147.063373] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  147.063682] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  147.064293] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  147.064899] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  147.065504] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  147.068398] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  147.068714] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  147.069031] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 1e
[  147.073750] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  147.103729] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  147.107107] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  147.124321] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  147.126450] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  147.143017] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  147.143342] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  147.155891] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  147.155902] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR3x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  147.157989] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  147.158590] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  147.158597] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  147.159381] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[  147.159385] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000b6cb327b
[  147.159396] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  147.159401] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  147.159405] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  147.159409] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  147.159413] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  147.159417] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  147.160013] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  147.160019] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  147.160023] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  147.160026] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  147.160030] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  147.160033] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  147.160037] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  147.160042] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  147.160046] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  147.160049] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  147.160053] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  147.160074] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160086] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160090] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  147.160094] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  147.160097] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[  147.160108] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160119] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160122] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  147.160125] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  147.160128] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[  147.160139] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160150] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160153] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  147.160156] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  147.160159] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[  147.160170] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160181] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  147.160185] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  147.160187] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  147.160190] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[  147.160272] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.160288] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.160385] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.160391] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  147.160409] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000ad05edf0
[  147.160444] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160447] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160448] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160455] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160456] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160458] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160460] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160462] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160463] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.160480] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  147.160485] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00005b8d16ca: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  147.160491] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  147.160494] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  147.160497] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  147.160499] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  147.160649] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  147.160988] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000db32d367) mode(1)
[  147.176671] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  147.177395] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  147.178130] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  147.178724] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  147.181973] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  147.183965] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  147.184569] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  147.184573] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  147.185177] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  147.185182] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  147.185785] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  147.185789] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  147.186094] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  147.186697] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  147.187300] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  147.187905] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  147.189782] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  147.189792] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[  147.189798] [drm:dal_ddc_open] dal_ddc_open():569
[  147.189804] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[  147.190438] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[  147.190446] [drm:dal_ddc_open] dal_ddc_open():569
[  147.190452] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[  147.191931] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 00 00 =
80 02
[  147.191941] amdgpu 0000:72:00.0: [drm:dp_parse_link_loss_status] dp_par=
se_link_loss_status: Link Status changed.
[  147.192241] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  147.192939] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 01
[  147.192943] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] Status:=20
[  147.192950] amdgpu 0000:72:00.0: [drm:handle_hpd_rx_irq] queue work to =
handle hpd_rx offload work
[  147.193246] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  147.193558] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  147.198232] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  147.228162] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  147.231494] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  147.248679] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  147.250714] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  147.267259] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  147.267569] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  147.285984] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  147.285998] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  147.286015] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  147.286500] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  147.286802] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  147.286808] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  147.286814] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  147.287796] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  147.287800] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  147.287803] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  147.287806] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  147.287810] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  147.287838] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  147.289405] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  147.289416] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[  147.289422] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  147.289425] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.289429] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[  147.289432] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  147.289436] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.289439] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[  147.289442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  147.289445] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.289449] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  147.289452] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  147.289455] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.289458] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  147.289455] amdgpu 0000:72:00.0: [drm:dp_parse_link_loss_status] dp_par=
se_link_loss_status: Link Status changed.
[  147.289462] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  147.289466] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  147.289469] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[  147.289472] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  147.289476] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.289479] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[  147.289482] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  147.289486] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.289489] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[  147.289492] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  147.289496] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.289499] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[  147.289502] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  147.289505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.290068] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 01
[  147.290545] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  147.290906] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  147.294954] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  147.294959] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  147.294963] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  147.294968] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  147.294972] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  147.295496] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  147.295511] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  147.311148] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  147.311152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  147.311183] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311187] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311191] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311194] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D00000000b6cb327b type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[  147.311198] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311208] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  147.311214] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[  147.311234] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  147.311261] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[  147.311263] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[  147.311265] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[  147.311267] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[  147.311268] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[  147.311270] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[  147.311271] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[  147.311273] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[  147.311274] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[  147.311276] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[  147.311278] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  147.311279] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[  147.311281] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[  147.311283] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[  147.313617] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  147.313670] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313672] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313678] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313680] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313681] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313684] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313686] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.313702] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  147.313705] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  147.313708] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.313711] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  147.313714] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  147.313717] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  147.313723] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  147.364877] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[  147.364887] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  147.364891] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  147.364899] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  147.394749] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  147.394764] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  147.394770] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  147.394775] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  147.394780] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  147.394785] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  147.395055] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  147.395063] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  147.395069] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  147.395074] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  147.395079] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  147.395084] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  147.395094] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  147.395101] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  147.395105] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  147.395152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395173] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.395293] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395307] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  147.395312] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.395416] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395431] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  147.395435] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.395542] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395557] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  147.395561] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.395660] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395673] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.395755] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395765] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.395837] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.395919] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.395929] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.396001] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396011] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.396084] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396093] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.396165] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396174] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.396246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396256] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.396333] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  147.396422] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396434] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  147.396510] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396522] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  147.396589] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396597] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.396665] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396673] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.396750] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.396825] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396832] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.396898] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396905] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.396973] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.396980] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.397049] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397056] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.397122] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397129] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.397195] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397203] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.397269] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397276] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.397342] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397350] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.397428] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397439] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  147.397516] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397528] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  147.397607] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397618] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  147.397695] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397706] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  147.397783] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397795] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  147.397874] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397886] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  147.397963] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.397974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  147.398035] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398042] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  147.398098] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398105] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  147.398163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398170] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  147.398249] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398261] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  147.398337] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398349] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  147.398424] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398436] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  147.398512] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398524] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  147.398587] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398594] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  147.398658] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398665] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  147.398722] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398728] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  147.398799] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398811] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.398872] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398878] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.398935] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.398941] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.398997] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.399003] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.399074] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.399086] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  147.399151] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  147.399155] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  147.399159] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  147.399164] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  147.399168] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  147.399172] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.399176] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.399180] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  147.399184] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.399188] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.399192] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  147.399196] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  147.399200] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  147.399204] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  147.399208] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  147.399212] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  147.399216] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  147.399220] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  147.399224] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  147.399228] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  147.399232] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  147.399236] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  147.399240] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  147.399244] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  147.399248] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  147.399252] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  147.399256] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  147.399260] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  147.399264] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  147.399268] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  147.399272] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  147.399276] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  147.399280] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  147.399284] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  147.399288] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  147.399292] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  147.399296] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  147.399300] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  147.399304] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  147.399308] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  147.399312] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  147.399316] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  147.399320] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  147.399324] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  147.399328] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  147.399332] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  147.399336] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  147.399340] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  147.399344] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  147.399348] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  147.399352] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  147.399357] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  147.399360] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  147.399364] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  147.399367] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  147.399371] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  147.399374] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  147.399377] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  147.399382] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  147.399384] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  147.399387] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  147.399389] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  147.399392] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  147.399394] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  147.399397] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  147.399401] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  147.399405] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  147.399408] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  147.399412] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  147.399486] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  147.399537] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399541] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399543] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399550] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399552] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399553] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399555] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399557] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.399579] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  147.399583] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  147.399586] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.399589] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  147.399593] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  147.399596] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  147.428252] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  147.428264] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[  147.428270] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  147.446366] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  147.446374] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  147.446382] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  147.478161] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  147.478176] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  147.478182] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  147.478187] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  147.478192] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  147.478197] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  147.478433] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  147.478440] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  147.478446] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  147.478452] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  147.478457] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  147.478462] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  147.478471] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  147.478478] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  147.478483] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  147.478529] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.478550] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.478671] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.478686] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  147.478691] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.478795] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.478810] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  147.478814] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.478921] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.478937] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  147.478941] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479039] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479148] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479162] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479257] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479270] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479366] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479379] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479475] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479489] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479584] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479597] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479681] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479690] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479771] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  147.479848] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479860] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  147.479937] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.479949] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  147.480026] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480037] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  147.480105] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480113] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480181] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480189] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480266] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480278] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480340] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480347] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480413] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480420] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480496] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480562] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480570] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480636] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480709] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480716] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480782] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480790] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480856] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480863] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  147.480943] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.480963] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  147.481039] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481051] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  147.481128] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481139] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  147.481215] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481227] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  147.481303] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481315] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  147.481391] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481402] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  147.481478] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481490] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  147.481551] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481558] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  147.481615] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481621] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  147.481680] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481687] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  147.481766] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481778] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  147.481854] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481866] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  147.481942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.481953] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  147.482029] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482040] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  147.482103] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482110] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  147.482175] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482181] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  147.482238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482244] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  147.482315] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482326] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.482387] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482393] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.482449] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482455] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.482511] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482517] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  147.482588] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  147.482599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  147.482664] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  147.482668] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  147.482672] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  147.482677] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  147.482681] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  147.482685] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.482689] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.482693] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  147.482697] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.482701] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  147.482705] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  147.482709] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  147.482713] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  147.482717] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  147.482721] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  147.482725] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  147.482729] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  147.482733] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  147.482737] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  147.482741] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  147.482745] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  147.482749] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  147.482753] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  147.482757] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  147.482761] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  147.482765] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  147.482769] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  147.482773] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  147.482777] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  147.482781] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  147.482785] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  147.482789] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  147.482793] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  147.482797] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  147.482802] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  147.482806] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  147.482810] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  147.482814] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  147.482818] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  147.482822] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  147.482826] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  147.482830] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  147.482834] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  147.482838] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  147.482842] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  147.482846] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  147.482850] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  147.482854] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  147.482858] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  147.482862] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  147.482866] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  147.482869] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  147.482873] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  147.482876] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  147.482879] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  147.482883] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  147.482886] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  147.482889] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  147.482893] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  147.482895] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  147.482898] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  147.482900] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  147.482902] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  147.482905] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  147.482907] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  147.482911] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  147.482915] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  147.482918] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  147.482921] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  147.482964] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  147.483012] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483015] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483017] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483021] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483023] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483024] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483026] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483028] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483029] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  147.483048] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  147.483052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  147.483056] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  147.483059] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  147.483062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  147.483065] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  147.511508] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  149.365220] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  149.365234] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  152.323588] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  152.323603] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[  152.323609] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[  152.323615] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[  152.329492] PM: resume devices took 6.270 seconds
[  152.329936] OOM killer enabled.
[  152.329938] Restarting tasks: Starting
[  152.330153] Restarting tasks: Done
[  152.330163] efivarfs: resyncing variable state
[  152.330285] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  152.330603] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  152.333343] efivarfs: finished resyncing variable state
[  152.344904] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  152.344963] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344967] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344969] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344972] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344974] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344976] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344978] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344980] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344982] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.344999] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  152.345004] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  152.345007] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  152.345011] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  152.345014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  152.345018] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  152.353412] PM: suspend exit
[  152.378221] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  152.428668] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  152.428746] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428751] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428759] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428762] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428765] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428767] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428770] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428773] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  152.428794] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  152.428800] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  152.428805] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  152.428810] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  152.428815] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  152.428820] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  152.461749] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  154.633682] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  154.633709] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  159.373442] PM: suspend entry (deep)
[  159.395203] Filesystems sync: 0.021 seconds
[  159.401284] Freezing user space processes
[  159.408657] Freezing user space processes completed (elapsed 0.007 seco=
nds)
[  159.408664] OOM killer disabled.
[  159.408667] Freezing remaining freezable tasks
[  159.409838] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[  159.409870] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[  159.411769] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  159.412023] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[  159.412034] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[  159.415670] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  159.415681] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x0000000075181372
[  159.415693] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  159.415818] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  159.415841] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  159.415896] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  159.415900] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  159.415903] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  159.415907] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  159.415910] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  159.415920] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  159.415927] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  159.421171] queueing ieee80211 work while going to suspend
[  159.428587] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[  159.428606] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  159.428611] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  159.428630] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  159.444788] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  159.444980] ata2.00: Entering standby power mode
[  159.445257] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[  159.445270] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[  159.445352] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  159.515731] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  159.515756] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  159.516163] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  159.516457] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[  159.516866] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  159.517063] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[  159.517087] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  159.517094] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000db32d367) mode(1)
[  159.517102] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  159.517106] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  159.517109] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  159.517776] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  159.517786] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  159.517792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  159.517796] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  159.517799] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  159.517806] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  159.517864] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  159.535149] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  159.565151] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  160.804217] PM: suspend devices took 1.390 seconds
[  161.025681] thunderbolt 0000:71:00.0: suspending...
[  161.025686] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  161.026359] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[  161.026870] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  161.026946] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[  161.027350] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[  161.027846] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[  161.028251] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[  161.028256] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  161.028480] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  161.028606] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  161.028657] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[  161.028783] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 18
[  161.028786] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 1
[  161.028789] thunderbolt 0000:71:00.0: 0:1: credits: released DP: 2
[  161.028796] thunderbolt 0000:71:00.0: 0: suspending switch
[  161.028799] thunderbolt 0000:71:00.0: 1: suspending switch
[  161.028801] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  161.029435] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  161.030675] thunderbolt 0000:71:00.0: suspend finished
[  161.030678] thunderbolt 0000:71:00.0: stopping RX ring 0
[  161.030682] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  161.030697] thunderbolt 0000:71:00.0: stopping TX ring 0
[  161.030701] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  161.030712] thunderbolt 0000:71:00.0: control channel stopped
[  161.236496] ACPI: PM: Preparing to enter system sleep state S3
[  161.524885] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  161.547298] ACPI: PM: Saving platform NVS memory
[  161.547811] Disabling non-boot CPUs ...
[  161.549839] smpboot: CPU 15 is now offline
[  161.551824] smpboot: CPU 14 is now offline
[  161.553761] smpboot: CPU 13 is now offline
[  161.555624] smpboot: CPU 12 is now offline
[  161.557521] smpboot: CPU 11 is now offline
[  161.559326] smpboot: CPU 10 is now offline
[  161.561221] smpboot: CPU 9 is now offline
[  161.563090] smpboot: CPU 8 is now offline
[  161.563432] Spectre V2 : Update user space SMT mitigation: STIBP off
[  161.564988] smpboot: CPU 7 is now offline
[  161.566761] smpboot: CPU 6 is now offline
[  161.568503] smpboot: CPU 5 is now offline
[  161.570340] smpboot: CPU 4 is now offline
[  161.572081] smpboot: CPU 3 is now offline
[  161.573856] smpboot: CPU 2 is now offline
[  161.575637] smpboot: CPU 1 is now offline
[  161.576533] ACPI: PM: Low-level resume complete
[  161.576563] ACPI: PM: Restoring platform NVS memory
[  161.656291] AMD-Vi: Virtual APIC enabled
[  161.758635] AMD-Vi: Virtual APIC enabled
[  161.758984] LVT offset 0 assigned for vector 0x400
[  161.759571] Enabling non-boot CPUs ...
[  161.759598] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  161.762343] CPU1 is up
[  161.762363] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  161.765054] CPU2 is up
[  161.765073] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  161.767754] CPU3 is up
[  161.767772] smpboot: Booting Node 0 Processor 4 APIC 0x8
[  161.770618] CPU4 is up
[  161.770648] smpboot: Booting Node 0 Processor 5 APIC 0xa
[  161.773389] CPU5 is up
[  161.773415] smpboot: Booting Node 0 Processor 6 APIC 0xc
[  161.776130] CPU6 is up
[  161.776155] smpboot: Booting Node 0 Processor 7 APIC 0xe
[  161.779006] CPU7 is up
[  161.779032] smpboot: Booting Node 0 Processor 8 APIC 0x1
[  161.781835] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[  161.781872] CPU8 is up
[  161.781896] smpboot: Booting Node 0 Processor 9 APIC 0x3
[  161.784057] Spurious APIC interrupt (vector 0xFF) on CPU#9, should neve=
r happen.
[  161.784680] CPU9 is up
[  161.784702] smpboot: Booting Node 0 Processor 10 APIC 0x5
[  161.786832] Spurious APIC interrupt (vector 0xFF) on CPU#10, should nev=
er happen.
[  161.787562] CPU10 is up
[  161.787587] smpboot: Booting Node 0 Processor 11 APIC 0x7
[  161.789720] Spurious APIC interrupt (vector 0xFF) on CPU#11, should nev=
er happen.
[  161.790376] CPU11 is up
[  161.790405] smpboot: Booting Node 0 Processor 12 APIC 0x9
[  161.792536] Spurious APIC interrupt (vector 0xFF) on CPU#12, should nev=
er happen.
[  161.793351] CPU12 is up
[  161.793376] smpboot: Booting Node 0 Processor 13 APIC 0xb
[  161.795507] Spurious APIC interrupt (vector 0xFF) on CPU#13, should nev=
er happen.
[  161.796223] CPU13 is up
[  161.796248] smpboot: Booting Node 0 Processor 14 APIC 0xd
[  161.798380] Spurious APIC interrupt (vector 0xFF) on CPU#14, should nev=
er happen.
[  161.799062] CPU14 is up
[  161.799087] smpboot: Booting Node 0 Processor 15 APIC 0xf
[  161.801221] Spurious APIC interrupt (vector 0xFF) on CPU#15, should nev=
er happen.
[  161.801929] CPU15 is up
[  161.804283] ACPI: PM: Waking up from system sleep state S3
[  162.207685] thunderbolt 0000:71:00.0: control channel starting...
[  162.207689] thunderbolt 0000:71:00.0: starting TX ring 0
[  162.207697] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  162.207700] thunderbolt 0000:71:00.0: starting RX ring 0
[  162.207707] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  162.207715] thunderbolt 0000:71:00.0: resuming...
[  162.207716] thunderbolt 0000:71:00.0: 0: resuming switch
[  162.207718] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[  162.207840] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  162.208729] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  162.210985] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  162.211100] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  162.211105] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  162.213379] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  162.213458] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  162.213533] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  162.213694] thunderbolt 0000:71:00.0: 1: resuming switch
[  162.213815] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[  162.214009] thunderbolt 0000:71:00.0: 1: link: USB4
[  162.214011] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  162.214226] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  162.214278] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[  162.214329] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  162.214333] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  162.214881] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[  162.217376] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  162.217477] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  162.217483] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  162.217794] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[  162.218376] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  162.218781] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  162.219035] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  162.220705] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  162.220791] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  162.222019] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  162.222022] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  162.222024] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  162.222103] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0xe2c7a00=
0
[  162.222106] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000096d=
2
[  162.222108] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[  162.222458] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x9=
6d2e2c7
[  162.223234] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  162.224112] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  162.224391] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  162.224394] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[  162.224527] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[  162.224654] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  162.225145] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  162.225576] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  162.225731] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  162.225733] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  162.225735] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  162.225737] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  162.225739] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  162.225741] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.225939] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  162.225941] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  162.225944] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  162.225947] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  162.225949] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  162.225951] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.226011] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  162.226012] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  162.226117] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  162.226119] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  162.226121] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  162.226123] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  162.226125] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  162.226127] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  162.226349] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  162.226351] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  162.226353] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  162.226355] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  162.226356] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  162.226358] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.226453] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  162.226606] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  162.226609] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[  162.226731] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[  162.226978] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  162.227131] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  162.227133] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[  162.227136] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  162.227138] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  162.227140] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  162.227143] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.227356] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  162.227358] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[  162.227360] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  162.227363] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  162.227365] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  162.227367] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.227425] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  162.227428] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  162.227530] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  162.227532] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[  162.227534] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  162.227537] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  162.227539] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  162.227541] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.227752] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  162.227754] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[  162.227756] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  162.227759] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  162.227761] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  162.227764] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.227857] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  162.228004] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[  162.328325] thunderbolt 0000:71:00.0: resume finished
[  162.328378] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[  162.328414] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  162.328448] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  162.328805] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  162.328812] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  162.328940] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  162.329001] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  162.329422] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  162.329425] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  162.329936] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  162.330372] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  162.330606] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  162.330659] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  162.330787] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  162.330843] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  162.330901] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  162.330909] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 18
[  162.330921] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 1
[  162.330926] thunderbolt 0000:71:00.0: 0:1: credits: allocated DP: 2
[  162.330928] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  162.331296] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  162.331300] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  162.331470] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  162.331474] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  162.331693] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  162.331696] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[  162.331699] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  162.331702] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  162.331705] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  162.331707] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  162.331925] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  162.331927] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[  162.331930] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  162.331933] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  162.331936] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  162.331938] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.332001] thunderbolt 0000:71:00.0: Video path activation complete
[  162.332003] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  162.332182] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  162.332185] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  162.332188] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  162.332191] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  162.332193] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[  162.332196] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  162.332401] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  162.332404] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[  162.332407] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  162.332409] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  162.332412] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  162.332414] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.332480] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  162.332482] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  162.332592] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  162.332595] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[  162.332597] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  162.332600] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  162.332602] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  162.332605] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  162.332827] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  162.332829] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[  162.332832] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  162.332835] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  162.332837] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  162.332839] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  162.332936] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  162.333326] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  162.333380] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  162.333382] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  162.358496] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.443525] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.523402] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.526413] pci 0000:00:00.0: enhanced atomics disabled
[  162.527235] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  162.528274] nvme nvme0: D3 entry latency set to 10 seconds
[  162.528715] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[  162.528743] amdgpu 0000:72:00.0: PSP is resuming...
[  162.532720] xhci_hcd 0000:0c:00.0: xHC error in resume, USBSTS 0x401, R=
einit
[  162.532723] usb usb1: root hub lost power or was reset
[  162.532726] usb usb2: root hub lost power or was reset
[  162.532969] nvme nvme0: 16/0/0 default/read/poll queues
[  162.552163] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[  162.613523] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.693360] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.773524] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.853330] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.909715] ata3: SATA link down (SStatus 0 SControl 300)
[  162.909910] ata4: SATA link down (SStatus 0 SControl 300)
[  162.910288] ata1: SATA link down (SStatus 0 SControl 300)
[  162.933427] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  162.958175] usb 1-9: reset high-speed USB device number 3 using xhci_hc=
d
[  163.013424] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  163.068298] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  163.074883] sd 1:0:0:0: [sda] Starting disk
[  163.081433] ata2.00: configured for UDMA/133
[  163.093204] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  163.173258] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  163.187031] usb 1-6: WARN: invalid context state for evaluate context c=
ommand.
[  163.218006] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[  163.225972] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[  163.225975] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[  163.225978] amdgpu 0000:72:00.0: SMU is resuming...
[  163.251795] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  163.253261] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  163.260409] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[  163.260441] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[  163.261385] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  163.261396] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  163.261403] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  163.262041] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  163.262733] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  163.262737] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  163.262740] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  163.263480] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[  163.264515] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[  163.264532] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  163.264537] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  163.264541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[  163.264548] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  163.264551] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  163.264554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[  163.264559] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  163.264561] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  163.264564] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[  163.279287] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  163.279305] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  163.279311] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  163.280062] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  163.280755] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  163.280759] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  163.280762] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  163.281363] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  163.281957] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.283184] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.284664] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.286031] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.287252] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.288475] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.289825] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.291191] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.292590] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.293857] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.295262] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.296667] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.298021] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.299232] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.300452] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.301796] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.303193] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.304497] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.305798] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.307008] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.308218] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.309428] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.310629] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.311841] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.313266] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.314486] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.315705] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.317120] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.318326] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.319634] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.320852] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.322070] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  163.322075] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  163.322079] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  163.322710] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  163.323602] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  163.324410] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  163.333587] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  163.359107] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  163.359991] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  163.360755] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  163.361591] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  163.362331] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  163.363089] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  163.363900] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  163.363903] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  163.364650] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  163.365621] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  163.366455] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  163.367048] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  163.368151] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  163.368155] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  163.368158] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  163.368161] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  163.368833] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  163.369427] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  163.370034] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  163.370657] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  163.371248] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  163.371844] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  163.372439] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  163.373057] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  163.373649] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  163.374244] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  163.374554] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  163.374558] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  163.374896] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  163.375487] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  163.375492] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  163.388417] usb 1-6: reset full-speed USB device number 2 using xhci_hc=
d
[  163.388489] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  163.388868] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  163.388876] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  163.389182] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  163.389550] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  163.389608] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  163.389909] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  163.389913] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/18720 Mb/s
[  163.390538] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  163.390966] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  163.390969] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  163.390971] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  163.391046] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  163.391048] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  163.412010] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  163.412016] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  163.412020] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  163.412024] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  163.412027] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  163.412031] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  163.412040] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  163.412043] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  163.412646] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  163.413442] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  163.414253] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  163.414256] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  163.414259] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  163.414262] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  163.414264] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  163.414268] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  163.414271] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000845ca063 is now Connected prev_sink=3D00000000b=
6cb327b edid same=3D1
[  163.415576] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  163.415581] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  163.419193] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  163.444594] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  163.445193] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  163.445197] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  163.445789] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  163.445794] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  163.446257] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  163.447056] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  163.447890] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  163.448655] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  163.452380] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  163.452682] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  163.453157] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  163.453694] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  163.459407] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  163.493375] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  163.496986] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  163.514550] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  163.517189] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  163.533767] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  163.534095] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  163.548904] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  163.548921] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  163.551228] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  163.551835] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  163.551843] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  163.552501] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[  163.552507] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000845ca063
[  163.552522] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  163.552528] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  163.552533] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  163.552536] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  163.552540] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  163.552544] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  163.553175] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  163.553181] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  163.553185] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  163.553189] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  163.553192] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  163.553196] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  163.553199] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  163.553204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  163.553208] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  163.553212] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  163.553216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  163.553250] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553264] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553268] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  163.553272] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  163.553275] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[  163.553289] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553302] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553305] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  163.553308] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  163.553311] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[  163.553324] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553336] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553340] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  163.553343] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  163.553345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[  163.553358] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553371] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  163.553374] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  163.553377] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  163.553380] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[  163.553498] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.553521] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.553727] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.553737] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  163.553758] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x000000007d0661c6
[  163.553794] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553797] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553798] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553808] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553810] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553812] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553813] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553815] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553817] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.553824] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  163.553830] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00005b8d16ca: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  163.553836] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  163.553839] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  163.553842] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  163.553844] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  163.553992] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  163.554020] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  163.554027] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[  163.554032] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[  163.554037] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[  163.554075] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  163.554080] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[  163.554102] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[  163.554105] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[  163.554127] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[  163.554130] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[  163.554151] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[  163.554154] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[  163.554272] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[  163.554278] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[  163.554284] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[  163.554890] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  163.554894] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  163.579289] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000394a1b74) mode(1)
[  163.595019] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  163.595956] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  163.596928] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  163.597521] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  163.601140] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  163.603141] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  163.603744] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  163.603748] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  163.604523] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  163.604527] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  163.605249] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  163.605253] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  163.605552] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  163.606156] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  163.606924] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  163.607824] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  163.610964] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  163.611427] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  163.611983] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  163.612294] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  163.617173] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  163.650156] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  163.653558] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  163.670789] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  163.673254] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  163.689833] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  163.690161] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  163.709080] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  163.709099] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  163.709119] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  163.709646] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  163.709947] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  163.709953] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  163.709959] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  163.710949] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  163.710959] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  163.710966] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  163.710969] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  163.710973] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  163.710977] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  163.711020] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  163.712205] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  163.712213] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[  163.712218] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  163.712222] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.712226] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[  163.712229] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  163.712232] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.712236] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[  163.712239] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  163.712242] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.712245] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  163.712248] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  163.712251] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.712254] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  163.712258] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  163.712261] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  163.712265] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[  163.712268] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  163.712271] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.712275] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[  163.712278] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  163.712281] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.712285] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[  163.712288] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  163.712291] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.712294] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[  163.712297] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  163.712300] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.732158] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  163.732174] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  163.732179] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  163.732185] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  163.732190] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  163.732837] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  163.732947] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  163.746103] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  163.746107] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  163.746141] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746146] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746149] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D00000000845ca063 type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[  163.746156] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746160] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746166] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746169] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  163.746172] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[  163.746194] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  163.746217] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[  163.746219] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[  163.746221] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[  163.746223] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[  163.746224] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[  163.746226] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[  163.746227] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[  163.746229] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[  163.746230] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[  163.746232] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[  163.746233] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  163.746235] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[  163.746237] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[  163.746239] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[  163.748620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  163.748701] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748705] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748707] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748713] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748715] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748718] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748720] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748722] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748724] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.748755] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  163.748760] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  163.748765] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.748769] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  163.748773] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  163.748778] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  163.748787] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  163.800624] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[  163.800633] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  163.800637] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  163.800646] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  163.830011] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  163.830031] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  163.830038] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  163.830043] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  163.830049] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  163.830054] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  163.830301] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  163.830309] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  163.830315] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  163.830321] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  163.830326] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  163.830331] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  163.830343] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  163.830352] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  163.830356] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  163.830404] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.830433] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.830633] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.830648] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.830652] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.830774] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.830789] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.830794] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.830918] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.830936] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.830939] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831035] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831045] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.831048] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831138] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831148] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.831151] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831241] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831251] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.831254] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831354] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831443] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831453] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831545] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831555] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831644] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831653] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831741] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831750] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.831835] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  163.831933] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.831945] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  163.832029] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832040] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  163.832115] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832123] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832199] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832207] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832292] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832304] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832381] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832451] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832458] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832531] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832538] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832610] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832618] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832690] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832699] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832772] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832779] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832855] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832863] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.832935] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.832942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.833025] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833036] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  163.833120] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833132] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  163.833216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833227] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  163.833310] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833322] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  163.833405] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833416] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  163.833500] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833511] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  163.833594] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833605] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  163.833674] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833681] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  163.833750] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833757] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  163.833827] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833834] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  163.833917] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.833928] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  163.834011] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834023] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  163.834106] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834116] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  163.834200] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  163.834281] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834288] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  163.834356] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834362] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  163.834431] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834437] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  163.834520] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834532] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.834606] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834612] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.834687] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834693] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.834767] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834774] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.834862] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.834873] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  163.834951] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  163.834956] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  163.834961] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  163.834965] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  163.834970] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  163.834974] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.834978] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.834982] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  163.834987] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.834991] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.834995] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  163.834999] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  163.835003] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  163.835007] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  163.835011] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  163.835016] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  163.835020] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  163.835024] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  163.835028] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  163.835033] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  163.835037] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  163.835041] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  163.835045] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  163.835050] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  163.835054] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  163.835058] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  163.835062] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  163.835066] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  163.835071] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  163.835075] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  163.835079] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  163.835084] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  163.835088] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  163.835093] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  163.835097] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  163.835101] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  163.835105] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  163.835109] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  163.835114] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  163.835118] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  163.835122] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  163.835126] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  163.835131] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  163.835135] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  163.835139] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  163.835143] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  163.835147] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  163.835152] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  163.835156] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  163.835160] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  163.835164] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  163.835169] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  163.835172] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  163.835176] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  163.835180] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  163.835184] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  163.835187] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  163.835191] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  163.835195] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  163.835198] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  163.835201] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  163.835203] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  163.835206] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  163.835208] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  163.835210] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  163.835215] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  163.835220] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  163.835223] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  163.835228] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  163.835305] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  163.835354] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835357] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835359] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835364] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835366] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835368] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835369] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835371] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835373] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.835404] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  163.835409] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  163.835412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.835415] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  163.835418] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  163.835421] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  163.863180] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  163.863198] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[  163.863205] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  163.883342] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  163.883356] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  163.883374] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  163.883383] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  163.883390] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  163.883394] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  163.883398] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  163.883402] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  163.883406] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  163.883588] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  163.883594] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  163.883599] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  163.883603] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  163.883607] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  163.883610] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  163.883620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  163.883628] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  163.883631] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  163.883667] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.883692] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.883876] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.883887] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.883890] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.883986] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.883997] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.884000] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884105] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884117] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.884121] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884208] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884218] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.884221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884302] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884312] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.884315] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884395] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884404] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  163.884407] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884497] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884576] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884586] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884664] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884674] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884752] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884840] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884850] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  163.884934] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.884945] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  163.885029] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885041] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  163.885125] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885137] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  163.885212] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885220] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885296] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885304] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885390] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885401] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885471] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885478] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885548] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885555] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885627] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885634] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885706] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885713] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885785] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885871] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.885943] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.885950] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.886022] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886029] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  163.886112] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886123] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  163.886272] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  163.886367] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886378] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  163.886461] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886472] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  163.886556] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886567] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  163.886650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886661] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  163.886744] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886756] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  163.886825] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886831] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  163.886899] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886905] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  163.886976] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.886982] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  163.887065] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887076] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  163.887159] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887170] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  163.887253] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887264] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  163.887347] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887358] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  163.887428] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887435] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  163.887504] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887510] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  163.887578] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887584] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  163.887668] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887679] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.887747] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887753] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.887821] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887827] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.887896] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.887902] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  163.887994] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  163.888006] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  163.888082] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  163.888085] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  163.888090] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  163.888094] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  163.888098] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  163.888102] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.888106] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.888110] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  163.888114] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.888117] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  163.888121] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  163.888125] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  163.888129] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  163.888133] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  163.888137] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  163.888141] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  163.888144] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  163.888148] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  163.888152] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  163.888156] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  163.888160] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  163.888164] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  163.888168] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  163.888171] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  163.888175] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  163.888179] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  163.888183] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  163.888187] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  163.888191] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  163.888195] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  163.888198] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  163.888202] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  163.888206] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  163.888210] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  163.888214] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  163.888218] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  163.888222] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  163.888226] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  163.888230] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  163.888233] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  163.888237] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  163.888241] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  163.888245] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  163.888249] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  163.888253] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  163.888257] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  163.888260] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  163.888264] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  163.888268] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  163.888272] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  163.888276] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  163.888280] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  163.888283] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  163.888287] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  163.888290] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  163.888294] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  163.888297] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  163.888300] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  163.888303] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  163.888306] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  163.888308] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  163.888310] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  163.888313] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  163.888315] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  163.888317] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  163.913245] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  163.913272] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  163.913279] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  163.913287] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  163.913395] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  163.913517] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913522] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913525] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913531] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913534] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913536] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913539] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913541] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913543] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  163.913580] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  163.913585] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  163.913590] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  163.913594] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  163.913599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  163.913604] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  163.946585] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  164.144461] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  164.145326] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[  165.788338] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  165.788359] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  168.796591] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  168.796607] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[  168.796611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[  168.796615] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[  168.801852] PM: resume devices took 6.280 seconds
[  168.802184] OOM killer enabled.
[  168.802185] Restarting tasks: Starting
[  168.802440] Restarting tasks: Done
[  168.802451] efivarfs: resyncing variable state
[  168.802701] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  168.803018] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  168.805676] efivarfs: finished resyncing variable state
[  168.805688] PM: suspend exit
[  168.816539] btusb 1-9:1.2: failed to enumerate endpoints
[  168.828188] Bluetooth: hci0: Loading BT firmware: mediatek/mt7925/BT_RA=
M_CODE_MT7925_1_1_hdr.bin
[  168.828194] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build T=
ime: 20261016233221
[  168.841938] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  168.842008] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842012] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842014] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842018] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842020] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842022] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842024] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842026] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842028] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.842043] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  168.842047] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  168.842051] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  168.842054] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  168.842058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  168.842061] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  168.863230] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  168.870427] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  168.870486] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870490] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870492] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870495] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870497] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870499] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870501] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870503] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870505] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  168.870523] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  168.870527] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  168.870531] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  168.870534] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  168.870538] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  168.870541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  168.877928] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[  168.877954] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[  168.877973] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[  168.877994] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[  168.878012] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[  168.878030] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[  168.878047] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[  168.878065] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[  168.878082] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[  168.878100] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[  168.878117] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[  168.878425] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[  168.896528] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  168.917962] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[  168.918572] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[  168.918707] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x106128000 size 0x2000
[  168.918740] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10612a000 size 0x2000
[  168.918761] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10612c000 size 0x2000
[  168.918781] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10612e000 size 0x2000
[  168.918800] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[  168.918819] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Res=
ume done ret 0
[  170.656917] Bluetooth: hci0: Device setup in 1797234 usecs
[  170.656925] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection =
command is advertised, but not supported.
[  170.827318] Bluetooth: hci0: AOSP extensions version v1.00
[  170.827326] Bluetooth: hci0: AOSP quality report is supported
[  170.827544] Bluetooth: MGMT ver 1.23
[  175.008273] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[  175.067988] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[  175.088011] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[  176.084268] PM: suspend entry (deep)
[  176.100676] Filesystems sync: 0.016 seconds
[  176.105988] Freezing user space processes
[  176.107164] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[  176.107169] OOM killer disabled.
[  176.107171] Freezing remaining freezable tasks
[  176.108278] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[  176.108294] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[  176.109763] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  176.119136] queueing ieee80211 work while going to suspend
[  176.146991] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[  176.147001] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[  176.150057] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  176.150066] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000f920374a
[  176.150075] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  176.150181] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  176.150202] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  176.150261] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  176.150265] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  176.150268] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  176.150271] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  176.150274] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  176.150283] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  176.150290] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  176.158145] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  176.158464] ata2.00: Entering standby power mode
[  176.163562] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[  176.163577] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  176.163582] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  176.163595] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  176.180230] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[  176.180242] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[  176.180589] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  176.209669] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  176.210105] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  176.228421] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  176.248156] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  176.248575] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  176.248598] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  176.249307] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[  176.249914] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[  176.249941] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  176.249949] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000394a1b74) mode(1)
[  176.249959] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  176.249964] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  176.249968] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  176.250619] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  176.250630] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  176.250635] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  176.250639] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  176.250643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  176.250650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  176.250711] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  177.866286] PM: suspend devices took 1.750 seconds
[  178.088564] thunderbolt 0000:71:00.0: suspending...
[  178.088569] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  178.089097] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[  178.089512] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  178.089571] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[  178.089989] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[  178.090485] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[  178.090890] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[  178.090895] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  178.091119] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  178.091245] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  178.091302] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[  178.091433] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 18
[  178.091436] thunderbolt 0000:71:00.0: 1:1: credits: released DP: 1
[  178.091438] thunderbolt 0000:71:00.0: 0:1: credits: released DP: 2
[  178.091446] thunderbolt 0000:71:00.0: 0: suspending switch
[  178.091448] thunderbolt 0000:71:00.0: 1: suspending switch
[  178.091451] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  178.092082] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  178.093309] thunderbolt 0000:71:00.0: suspend finished
[  178.093311] thunderbolt 0000:71:00.0: stopping RX ring 0
[  178.093315] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  178.093331] thunderbolt 0000:71:00.0: stopping TX ring 0
[  178.093335] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  178.093346] thunderbolt 0000:71:00.0: control channel stopped
[  178.187841] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  178.297193] ACPI: PM: Preparing to enter system sleep state S3
[  178.607548] ACPI: PM: Saving platform NVS memory
[  178.607864] Disabling non-boot CPUs ...
[  178.609771] smpboot: CPU 15 is now offline
[  178.611907] smpboot: CPU 14 is now offline
[  178.613724] smpboot: CPU 13 is now offline
[  178.615484] smpboot: CPU 12 is now offline
[  178.617265] smpboot: CPU 11 is now offline
[  178.619059] smpboot: CPU 10 is now offline
[  178.620820] smpboot: CPU 9 is now offline
[  178.622673] smpboot: CPU 8 is now offline
[  178.622906] Spectre V2 : Update user space SMT mitigation: STIBP off
[  178.624416] smpboot: CPU 7 is now offline
[  178.626135] smpboot: CPU 6 is now offline
[  178.627884] smpboot: CPU 5 is now offline
[  178.629662] smpboot: CPU 4 is now offline
[  178.631359] smpboot: CPU 3 is now offline
[  178.633082] smpboot: CPU 2 is now offline
[  178.634742] smpboot: CPU 1 is now offline
[  178.635757] ACPI: PM: Low-level resume complete
[  178.635787] ACPI: PM: Restoring platform NVS memory
[  178.714781] AMD-Vi: Virtual APIC enabled
[  178.817123] AMD-Vi: Virtual APIC enabled
[  178.817362] LVT offset 0 assigned for vector 0x400
[  178.817927] Enabling non-boot CPUs ...
[  178.817964] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  178.821151] CPU1 is up
[  178.821171] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  178.823876] CPU2 is up
[  178.823893] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  178.826674] CPU3 is up
[  178.826691] smpboot: Booting Node 0 Processor 4 APIC 0x8
[  178.829385] CPU4 is up
[  178.829401] smpboot: Booting Node 0 Processor 5 APIC 0xa
[  178.832106] CPU5 is up
[  178.832124] smpboot: Booting Node 0 Processor 6 APIC 0xc
[  178.834831] CPU6 is up
[  178.834847] smpboot: Booting Node 0 Processor 7 APIC 0xe
[  178.837626] CPU7 is up
[  178.837643] smpboot: Booting Node 0 Processor 8 APIC 0x1
[  178.840451] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[  178.840481] CPU8 is up
[  178.840503] smpboot: Booting Node 0 Processor 9 APIC 0x3
[  178.842636] Spurious APIC interrupt (vector 0xFF) on CPU#9, should neve=
r happen.
[  178.843394] CPU9 is up
[  178.843411] smpboot: Booting Node 0 Processor 10 APIC 0x5
[  178.845539] Spurious APIC interrupt (vector 0xFF) on CPU#10, should nev=
er happen.
[  178.846170] CPU10 is up
[  178.846191] smpboot: Booting Node 0 Processor 11 APIC 0x7
[  178.848319] Spurious APIC interrupt (vector 0xFF) on CPU#11, should nev=
er happen.
[  178.848939] CPU11 is up
[  178.848956] smpboot: Booting Node 0 Processor 12 APIC 0x9
[  178.851084] Spurious APIC interrupt (vector 0xFF) on CPU#12, should nev=
er happen.
[  178.851841] CPU12 is up
[  178.851857] smpboot: Booting Node 0 Processor 13 APIC 0xb
[  178.853988] Spurious APIC interrupt (vector 0xFF) on CPU#13, should nev=
er happen.
[  178.854663] CPU13 is up
[  178.854680] smpboot: Booting Node 0 Processor 14 APIC 0xd
[  178.856812] Spurious APIC interrupt (vector 0xFF) on CPU#14, should nev=
er happen.
[  178.857472] CPU14 is up
[  178.857493] smpboot: Booting Node 0 Processor 15 APIC 0xf
[  178.859626] Spurious APIC interrupt (vector 0xFF) on CPU#15, should nev=
er happen.
[  178.860417] CPU15 is up
[  178.862798] ACPI: PM: Waking up from system sleep state S3
[  179.297421] thunderbolt 0000:71:00.0: control channel starting...
[  179.297425] thunderbolt 0000:71:00.0: starting TX ring 0
[  179.297433] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  179.297436] thunderbolt 0000:71:00.0: starting RX ring 0
[  179.297443] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  179.297451] thunderbolt 0000:71:00.0: resuming...
[  179.297452] thunderbolt 0000:71:00.0: 0: resuming switch
[  179.297454] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[  179.297568] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  179.298527] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  179.298541] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  179.299327] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  179.299330] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  179.302061] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  179.302138] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  179.302216] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  179.302377] thunderbolt 0000:71:00.0: 1: resuming switch
[  179.302477] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[  179.302665] thunderbolt 0000:71:00.0: 1: link: USB4
[  179.302668] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  179.302890] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  179.302943] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[  179.302995] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  179.302999] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  179.303544] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[  179.306024] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  179.306047] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  179.306811] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[  179.307764] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  179.307770] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  179.308104] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[  179.308678] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  179.309107] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  179.309367] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  179.310584] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[  179.311087] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  179.312440] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  179.313169] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  179.313172] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  179.313175] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  179.313263] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x1eab600=
0
[  179.313266] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000098d=
8
[  179.313268] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[  179.313616] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x9=
8d81eab
[  179.314484] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  179.314749] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  179.314752] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[  179.314886] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[  179.315013] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  179.315524] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  179.315938] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  179.316091] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  179.316094] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  179.316097] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  179.316100] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  179.316103] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  179.316106] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.316302] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  179.316305] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  179.316307] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  179.316310] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  179.316312] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  179.316315] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.316379] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  179.316381] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  179.316495] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  179.316498] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  179.316500] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  179.316503] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  179.316506] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  179.316508] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  179.316717] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  179.316719] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  179.316722] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  179.316725] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  179.316727] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  179.316729] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.316824] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  179.316980] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  179.316983] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[  179.317120] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[  179.317402] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  179.317557] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  179.317559] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[  179.317562] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  179.317565] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  179.317567] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  179.317570] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.317769] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  179.317772] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[  179.317774] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  179.317777] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  179.317779] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  179.317781] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.317842] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  179.317844] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  179.317949] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  179.317952] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[  179.317954] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  179.317957] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  179.317959] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  179.317961] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.318173] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  179.318175] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[  179.318177] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  179.318180] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  179.318182] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  179.318184] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.318281] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  179.318427] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[  179.420587] thunderbolt 0000:71:00.0: resume finished
[  179.420641] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[  179.420677] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  179.420786] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  179.420792] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  179.420907] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  179.420996] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  179.421519] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  179.421524] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  179.422029] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  179.422451] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  179.422698] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  179.422758] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  179.422901] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  179.422959] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  179.423019] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  179.423027] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 18
[  179.423037] thunderbolt 0000:71:00.0: 1:1: credits: allocated DP: 1
[  179.423041] thunderbolt 0000:71:00.0: 0:1: credits: allocated DP: 2
[  179.423044] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  179.423409] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  179.423413] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  179.423600] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  179.423604] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  179.423828] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  179.423831] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[  179.423834] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  179.423838] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  179.423840] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  179.423843] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  179.424053] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  179.424055] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[  179.424058] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  179.424061] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  179.424064] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  179.424066] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.424128] thunderbolt 0000:71:00.0: Video path activation complete
[  179.424131] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  179.424289] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  179.424292] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  179.424295] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  179.424297] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  179.424300] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[  179.424303] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  179.424509] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  179.424511] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[  179.424514] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  179.424517] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  179.424519] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  179.424522] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.424606] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  179.424609] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  179.424717] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  179.424720] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[  179.424722] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  179.424725] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  179.424727] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  179.424730] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  179.424945] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  179.424948] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[  179.424951] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  179.424953] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  179.424956] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  179.424958] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  179.425055] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  179.425430] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  179.425485] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  179.425486] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  179.425493] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[  179.425497] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[  179.425500] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  179.450527] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  179.535578] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  179.599350] pci 0000:00:00.0: enhanced atomics disabled
[  179.600985] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  179.601597] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[  179.601629] amdgpu 0000:72:00.0: PSP is resuming...
[  179.601922] nvme nvme0: D3 entry latency set to 10 seconds
[  179.604551] xhci_hcd 0000:0c:00.0: xHC error in resume, USBSTS 0x401, R=
einit
[  179.604554] usb usb1: root hub lost power or was reset
[  179.604557] usb usb2: root hub lost power or was reset
[  179.606593] nvme nvme0: 16/0/0 default/read/poll queues
[  179.625631] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[  179.660762] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  179.745787] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  179.825869] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  179.905738] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  179.982305] ata3: SATA link down (SStatus 0 SControl 300)
[  179.982337] ata4: SATA link down (SStatus 0 SControl 300)
[  179.982364] ata1: SATA link down (SStatus 0 SControl 300)
[  179.985466] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  180.030348] usb 1-9: reset high-speed USB device number 3 using xhci_hc=
d
[  180.065881] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  180.140279] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  180.145730] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  180.146788] sd 1:0:0:0: [sda] Starting disk
[  180.153315] ata2.00: configured for UDMA/133
[  180.225518] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  180.259281] usb 1-6: WARN: invalid context state for evaluate context c=
ommand.
[  180.290878] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[  180.298838] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[  180.298841] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[  180.298844] amdgpu 0000:72:00.0: SMU is resuming...
[  180.305496] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  180.324580] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  180.333828] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[  180.333857] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[  180.334804] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  180.334814] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  180.334822] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  180.335454] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  180.336344] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  180.336348] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  180.336351] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  180.337184] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[  180.337491] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[  180.337508] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  180.337513] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  180.337517] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[  180.337524] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  180.337527] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  180.337529] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[  180.337534] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  180.337537] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  180.337540] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[  180.351359] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  180.351378] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  180.351386] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  180.352033] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  180.352726] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  180.352730] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  180.352733] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  180.353339] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  180.353945] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.355197] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.356417] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.357767] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.359154] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.360374] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.361582] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.362807] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.364158] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.365377] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.366620] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.367827] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.369036] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.370242] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.371458] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.372675] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.373891] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.375329] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.376541] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.377750] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.379183] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.380391] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.381607] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.382827] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.384046] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.385251] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.385325] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  180.386568] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.387965] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.389269] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.390481] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.391692] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.393012] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  180.393017] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  180.393021] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  180.393648] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  180.394383] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  180.395071] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  180.431434] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  180.432600] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  180.433212] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  180.433816] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  180.434786] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  180.435589] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  180.436183] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  180.436186] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  180.436794] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  180.437535] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  180.438357] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  180.439176] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  180.440039] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  180.440042] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  180.440045] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  180.440048] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  180.440414] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  180.440638] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  180.440799] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  180.440806] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  180.441044] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  180.441230] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  180.441360] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  180.441417] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  180.441716] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  180.441718] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/18720 Mb/s
[  180.441846] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  180.442331] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  180.442437] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  180.442741] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  180.442744] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  180.442745] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  180.442834] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  180.442836] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  180.443032] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  180.443626] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  180.444224] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  180.444815] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  180.445590] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  180.446378] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  180.446833] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  180.446836] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  180.447326] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  180.448091] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  180.448095] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  180.450313] usb 1-6: reset full-speed USB device number 2 using xhci_hc=
d
[  180.483565] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  180.483572] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  180.483577] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  180.483581] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  180.483585] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  180.483589] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  180.483598] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  180.483601] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  180.484204] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  180.484836] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  180.485431] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  180.485435] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  180.485438] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  180.485440] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  180.485443] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  180.485447] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  180.485450] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000b3f3bb2c is now Connected prev_sink=3D000000008=
45ca063 edid same=3D1
[  180.487093] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  180.487098] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  180.490305] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  180.515665] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  180.516257] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  180.516262] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  180.516857] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  180.516861] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  180.517158] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  180.517764] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  180.518369] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  180.518964] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  180.522761] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  180.523073] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  180.523383] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  180.523692] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  180.528781] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  180.561752] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  180.565550] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  180.583122] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  180.585352] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  180.602046] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  180.602374] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  180.621253] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  180.621272] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  180.623439] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  180.624043] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  180.624051] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  180.624524] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[  180.624530] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000b3f3bb2c
[  180.624544] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  180.624551] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  180.624555] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  180.624559] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  180.624563] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  180.624567] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  180.625197] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  180.625204] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  180.625208] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  180.625211] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  180.625215] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  180.625218] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  180.625222] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  180.625227] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  180.625231] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  180.625234] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  180.625238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  180.625272] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625286] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625290] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  180.625294] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  180.625297] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[  180.625310] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625323] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625326] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  180.625329] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  180.625332] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[  180.625345] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625358] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625361] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  180.625364] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  180.625366] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[  180.625380] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625392] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  180.625396] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  180.625399] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  180.625401] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[  180.625515] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.625537] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.625752] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.625761] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  180.625782] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x000000005133cba8
[  180.625818] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625821] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625823] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625833] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625835] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625836] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625838] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625840] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625841] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.625849] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  180.625855] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00005b8d16ca: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  180.625861] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  180.625864] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  180.625867] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  180.625869] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  180.626017] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  180.626045] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  180.626056] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[  180.626061] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[  180.626066] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[  180.626105] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  180.626114] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[  180.626136] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[  180.626140] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[  180.626162] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[  180.626166] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[  180.626188] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[  180.626191] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[  180.626457] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[  180.626463] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[  180.626470] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[  180.627065] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  180.627069] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  180.651750] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000e14a8f91) mode(1)
[  180.667488] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  180.668502] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  180.669241] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  180.669988] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  180.674263] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  180.676299] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  180.677059] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  180.677062] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  180.677870] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  180.677874] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  180.678477] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  180.678481] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  180.678780] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  180.679531] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  180.680360] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  180.680967] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  180.684258] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  180.684569] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  180.684880] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  180.685189] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  180.690663] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  180.723533] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  180.727589] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  180.744810] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  180.747297] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  180.763874] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  180.764202] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  180.781168] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  180.781187] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  180.781207] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  180.781731] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  180.782031] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  180.782036] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  180.782043] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  180.783032] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  180.783041] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  180.783049] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  180.783052] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  180.783056] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  180.783060] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  180.783110] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  180.784110] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  180.784119] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[  180.784124] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  180.784127] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.784131] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[  180.784135] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  180.784138] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.784141] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[  180.784145] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  180.784148] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.784151] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  180.784154] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  180.784158] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.784161] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  180.784165] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  180.784168] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  180.784172] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[  180.784175] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  180.784178] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.784182] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[  180.784185] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  180.784188] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.784192] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[  180.784195] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  180.784198] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.784201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[  180.784204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  180.784208] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.804920] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  180.804936] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  180.804941] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  180.804947] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  180.804952] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  180.805597] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  180.805705] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  180.818589] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  180.818593] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  180.818625] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818630] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818633] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818637] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D00000000b3f3bb2c type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[  180.818640] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818644] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818647] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818653] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  180.818656] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[  180.818677] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  180.818705] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[  180.818707] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[  180.818709] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[  180.818710] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[  180.818712] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[  180.818713] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[  180.818715] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[  180.818716] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[  180.818718] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[  180.818719] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[  180.818721] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  180.818723] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[  180.818725] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[  180.818726] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[  180.820862] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  180.820940] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820944] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820946] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820952] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820954] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820956] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820958] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820960] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820962] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.820992] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  180.820997] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  180.821001] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.821006] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  180.821010] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  180.821014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  180.821022] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  180.874431] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[  180.874446] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  180.874452] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  180.874464] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  180.902308] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  180.902332] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  180.902339] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  180.902349] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  180.902355] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  180.902360] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  180.902616] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  180.902624] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  180.902630] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  180.902636] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  180.902641] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  180.902646] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  180.902658] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  180.902667] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  180.902671] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  180.902720] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.902751] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.902957] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.902972] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.902977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903099] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903114] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.903118] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903242] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903258] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.903263] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903378] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903391] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.903395] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903510] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903523] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.903527] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903641] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903655] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.903659] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903756] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903766] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903861] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903871] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.903960] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.903969] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.904058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904067] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.904152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904162] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.904250] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904261] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  180.904346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904357] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  180.904442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904453] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  180.904528] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904536] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.904612] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904621] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.904706] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904717] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.904788] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904795] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.904865] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904872] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.904944] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.904952] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.905024] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905032] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.905105] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905113] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.905185] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905193] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.905265] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905273] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.905345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905352] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.905436] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905447] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  180.905531] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905543] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  180.905627] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905639] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  180.905723] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905734] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  180.905818] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905830] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  180.905914] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.905925] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  180.906008] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906019] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  180.906088] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906094] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  180.906163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906170] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  180.906240] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906247] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  180.906330] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906341] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  180.906424] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906435] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  180.906519] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906530] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  180.906613] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906624] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  180.906695] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906702] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  180.906770] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906777] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  180.906846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906853] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  180.906936] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.906947] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.907015] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.907021] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.907090] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.907096] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.907164] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.907170] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.907253] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.907264] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  180.907336] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  180.907341] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  180.907345] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  180.907349] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  180.907353] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  180.907357] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.907361] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.907365] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  180.907369] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.907373] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.907377] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  180.907381] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  180.907384] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  180.907388] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  180.907392] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  180.907396] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  180.907400] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  180.907404] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  180.907408] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  180.907411] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  180.907415] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  180.907419] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  180.907423] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  180.907427] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  180.907431] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  180.907435] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  180.907438] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  180.907442] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  180.907446] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  180.907450] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  180.907454] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  180.907458] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  180.907462] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  180.907466] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  180.907470] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  180.907474] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  180.907477] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  180.907481] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  180.907485] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  180.907489] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  180.907493] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  180.907497] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  180.907501] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  180.907505] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  180.907508] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  180.907512] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  180.907516] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  180.907520] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  180.907524] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  180.907528] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  180.907532] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  180.907536] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  180.907539] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  180.907543] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  180.907546] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  180.907550] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  180.907553] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  180.907557] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  180.907561] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  180.907563] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  180.907566] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  180.907568] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  180.907570] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  180.907573] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  180.907575] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  180.907581] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  180.907586] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  180.907589] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  180.907593] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  180.907677] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  180.907728] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907731] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907733] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907740] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907741] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907743] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907745] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907746] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907748] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.907780] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  180.907785] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  180.907788] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.907791] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  180.907794] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  180.907797] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  180.935618] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  180.935634] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[  180.935642] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  180.955792] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  180.955807] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  180.955824] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  180.955838] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  180.955847] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  180.955852] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  180.955857] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  180.955863] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  180.955868] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  180.956071] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  180.956077] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  180.956082] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  180.956086] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  180.956089] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  180.956093] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  180.956100] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  180.956108] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  180.956111] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  180.956147] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956167] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.956344] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956354] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.956358] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.956453] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956464] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.956467] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.956564] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956575] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.956578] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.956668] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956677] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.956680] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.956776] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956786] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.956789] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.956879] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956888] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  180.956891] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.956981] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.956991] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.957079] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957089] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.957178] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957187] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.957276] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957285] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.957370] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957379] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  180.957464] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957475] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  180.957559] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957571] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  180.957654] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957665] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  180.957740] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957748] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.957823] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957831] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.957915] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.957927] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.957997] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958003] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958073] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958080] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958159] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958231] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958310] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958317] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958389] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958397] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958469] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958476] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958547] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  180.958638] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958649] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  180.958732] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958744] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  180.958828] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958839] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  180.958922] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.958933] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  180.959016] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959027] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  180.959110] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959121] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  180.959204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959215] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  180.959283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959290] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  180.959358] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959364] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  180.959434] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959441] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  180.959524] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959535] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  180.959618] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959629] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  180.959711] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959723] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  180.959805] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959817] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  180.959886] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959893] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  180.959961] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.959967] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  180.960035] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.960042] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  180.960124] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.960136] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.960204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.960210] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.960289] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.960295] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.960355] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.960362] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  180.960442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  180.960454] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  180.960526] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  180.960530] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  180.960535] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  180.960539] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  180.960543] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  180.960547] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.960551] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.960555] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  180.960559] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.960562] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  180.960566] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  180.960570] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  180.960574] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  180.960578] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  180.960582] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  180.960586] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  180.960590] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  180.960593] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  180.960597] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  180.960601] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  180.960605] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  180.960609] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  180.960613] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  180.960617] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  180.960621] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  180.960624] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  180.960628] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  180.960632] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  180.960636] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  180.960640] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  180.960644] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  180.960648] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  180.960652] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  180.960656] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  180.960660] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  180.960663] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  180.960667] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  180.960671] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  180.960675] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  180.960679] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  180.960683] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  180.960687] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  180.960691] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  180.960695] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  180.960698] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  180.960702] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  180.960706] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  180.960710] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  180.960714] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  180.960718] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  180.985757] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  180.985791] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  180.985797] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  180.985803] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  180.985808] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  180.985813] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  180.985817] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  180.985822] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  180.985829] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  180.985832] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  180.985836] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  180.985839] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  180.985842] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  180.985846] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  180.985849] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  180.985859] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  180.985873] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  180.985877] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  180.985884] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  180.986005] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  180.986131] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986136] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986138] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986146] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986148] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986151] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986153] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986155] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986158] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  180.986195] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  180.986201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  180.986206] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  180.986211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  180.986215] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  180.986220] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  181.019176] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  181.213560] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  181.214427] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[  182.850498] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  182.850520] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  185.878896] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  185.878916] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[  185.878921] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[  185.878924] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[  185.884293] PM: resume devices took 6.290 seconds
[  185.884816] OOM killer enabled.
[  185.884818] Restarting tasks: Starting
[  185.885078] Restarting tasks: Done
[  185.885088] efivarfs: resyncing variable state
[  185.885368] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  185.885546] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  185.888211] efivarfs: finished resyncing variable state
[  185.888224] PM: suspend exit
[  185.898812] btusb 1-9:1.2: failed to enumerate endpoints
[  185.910424] Bluetooth: hci0: Loading BT firmware: mediatek/mt7925/BT_RA=
M_CODE_MT7925_1_1_hdr.bin
[  185.910431] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build T=
ime: 20261016233221
[  185.924236] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  185.924361] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924366] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924369] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924374] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924377] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924380] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924383] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924386] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924388] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.924406] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  185.924412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  185.924417] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  185.924422] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  185.924426] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  185.924431] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  185.952327] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  185.960109] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  185.960197] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[  185.960227] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[  185.960246] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[  185.960264] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[  185.960281] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[  185.960298] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[  185.960316] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960316] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[  185.960325] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960329] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960336] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960333] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[  185.960340] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960343] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960346] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960351] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960354] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  185.960350] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[  185.960368] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[  185.960374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  185.960381] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  185.960388] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  185.960385] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[  185.960394] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  185.960400] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  185.960405] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  185.960668] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[  185.986375] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  186.000729] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[  186.000869] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[  186.000967] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1317c8000 size 0x2000
[  186.000996] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1317ca000 size 0x2000
[  186.001020] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1317cc000 size 0x2000
[  186.001041] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1317ce000 size 0x2000
[  186.001059] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[  186.001078] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Res=
ume done ret 0
[  187.738111] Bluetooth: hci0: Device setup in 1796194 usecs
[  187.738119] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection =
command is advertised, but not supported.
[  187.908488] Bluetooth: hci0: AOSP extensions version v1.00
[  187.908497] Bluetooth: hci0: AOSP quality report is supported
[  187.908701] Bluetooth: MGMT ver 1.23

--nextPart5nLgcHdvQ8OxIoaNmrSu3A--



