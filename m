Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323603;
	b=rsyqJ0+XXtOg6sx1N59TLU9ZA4xdWvaxo6e2xnwITDWcE5Vb/nz0s4a3VQuRqd2+xwxl
	 I9spfYqIl/QsoGXdmqO3LiKEBmu71wocQA7ovhKtw/N7TjpQ2ztlyXdFjh6HspQ65jshl
	 a8KhOo/jFKwyJnMZK/QHRcHD2chtDFnOrUEqNPrVkCj1rGHvJiEYcFxaCf/xu9rOy6yeV
	 rgOrvcw7UBUzkkCEBlUrKojAkoMUepFbSQ2aG7y6sfcN6BvYW3PH2FVij/7/0X95KoWX7
	 3bUhMrxCcYBpbiO0Wp8Tb3AjGLBQiBfpLaQnIz2mSREOS+nYytgcXuSvNiFa4GY+Stg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323603;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=n2fg7oHPnPnRkxgUiMIeRlwU2Ixp/6dnqRB6l8B2a5E=;
	b=FuURlEiSvJjL11sWBeWCkYwrwUIb889d9ULz2DYYNpVzO5UtYbh01G/NREmYKAKHrUpv
	 4WjjS5YpJX/X2exYKSYOBt1JgVF6KUkq2lQBzoJUSEL4rM6Z5U5sICIwsrm0IexpJEGeV
	 a6YwuAsnP01jOpFecmftBplkzeZt/XQWe1G+pbXGiy43fpYtyzJUcJiOUcvBByHJ9A07i
	 Ukx33tbbefRqnwhm8zQJg8ke1HmzJnURr8T3i2L7OE7eB0aupRcBTnPEE7tDv4O1uOj3F
	 rauMwMlRlU8G5E+mhRbQOgcaO091CQ7/BNazql8YAKl81oySVOQgDF4H3Ciyaq4tY6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GzySp6VX;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808B0606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 18:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=GzySp6VX
DKIM2-Signature:  i=1; m=1; t=1796323597;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:U+dMrMscJx4psoqPO6jOUcuRKnOj
   VTIHmxrypHX254BZk2UKoNwFAu8PpIVdUPgDnPNT56pRj70opweu07UBOSVtcpaIFFXYZt46f4x
   +CxwOLi70+PgSCA1GEaH+L9vSoCWfmSzBrTAeDW4FvGtPb1tEEQB70G7Q5rVYzJ94uZU36Q0Qxm
   gc5zQS0eI5PRbIB1BWnN27DYwAN4Da99vNQU/78qUR8VqxPcbZkgcE+OFOeKUmNKYPHxArXRZV3
   SAOrBcOLcwcijB6UeGN22gwlR5lmYeEedUsKyVh5cDeQiSd1XrqRG33RanuhQcS5z6AdhpulVLs
   HWgpBAWrR9iLOQ==;
Message-Instance:  m=1;
 h=sha256:
   7ujOnY2am6Y1xOoH/13R/WC4VUgC7QHly8f27ClEGU8=:
   jGbkb8we/Y26kAaslATF3ImA9Z3tjhkmklQo1gh1/M4=,
  sha512:
   S12WAqQb2VMZS9/3WGUuD7hEnmgz1zhX/0dQ1jvo//zDn+Ez0p6dg+Y/Zv+ArghsiF2i7BbYX/Hqh28CtZArZg==:
   aNXnAHmPH57jxFkk6xuX8LLV5iEmPv2FvjZQ+iodhdMz/GD3WZjCAYL7zLIzbzXVT/yYWtXjkPvLSThHLBUZsA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796323597; x=1796928397; i=aloebbert@gmx.de;
	bh=n2fg7oHPnPnRkxgUiMIeRlwU2Ixp/6dnqRB6l8B2a5E=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=GzySp6VX0X2Red7JGJffc36XuzNHlzcZU5NUoFoQc1rngN7nML41Oyn/O2zfYzDN
	 QPoWi2pmDqaapV+6KbZbQfU1NCbJS0ZDAhlSMmWVeBM6nPsUwC/shrnj0j5B/TAET
	 kyjZK4XqquBkgw4Wq0cTCS/D4eMnR6E/eZ2wdO2xu5A7zBkoW50C7+VrDjJIXq2CC
	 X763MdY5R8444Myqcti46yM7Pq4dpKgDXBHsAz54NNxQPnCdJ5h00Ai6M7s2dIWam
	 JPRAq5F9juFWPD8/s/RnmhxBMqFKcaOE3dRRxQ93EU35Y/MupID++hUDbhPfQz3du
	 7iZC5QxoJnFZCNAA6g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MvsEn-1yRIa33uCN-012c0r; Thu, 03
 Dec 2026 19:46:37 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mario Limonciello <superm1@kernel.org>, linux-usb@vger.kernel.org
Subject:
 Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel after
 resume on Ryzen 8700G (7.4-rc4)
Date: Thu, 03 Dec 2026 19:46:35 +0100
Message-ID: <8HBCiDgeTTSZCak1oDncfQ@gmx.de>
In-Reply-To: <20261203172810.GB953667@black.igk.intel.com>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <ioZagLtoQxuBOr3I0l9VHA@gmx.de>
 <20261203172810.GB953667@black.igk.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPartKf3tJaRQRNylFnfE9oQh0g"
Content-Transfer-Encoding: 7Bit
X-Provags-ID: V03:K1:nteJAUvg6G4xJ7CKYkxnfps2ytQmUGb4FTN+euk7j3P7TyyrbkO
 4VVVZyu31slJCmbRaTvUcmIMhCV3E4/UZB/BDWWY4R0SIS6Ws9Sqs/XzZTVWi9Tga4EPks/
 GNbKJw207G2BSPVy1NqL1gtPj57sDufrIT0UFkAUKfvA0ns3R7TPaJ2tLfwQBJROwPGQ1Kd
 UReQD2RTMgSmA9818YTPw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:OlAsAYDCOYU=;+BkWaFWDTg+fNG3Qyhf7wzubHEX
 bGryBVu7jTO2JAmDgsSA0Wh+XfNU1D6WGEoAVXBVgfd0ZRiPpvCwP9lq7HskPL3R+5OCN8vL6
 bmrTpe5adkEG6AyFlMpAw5A3LOPKii9Gxph/GFy/cNW5ddVEUWwSS8BAILNtgUEEFPbQD755c
 7ihtd/SnG44zBirdMsRosy5FekLCZxoIMlAv/gA4Q65ie3NXqV0OWbU6Xe0JQA2dZWwkcALjD
 m/ca13kuaQMy9tk/90SveLjtKnzM6qMfi4atU+b7Ykt0j8QqpIen/2BMQhxHoxvpMH9gT1y81
 fHcwXOhTnnGEKIgwJCvmDpes4DOGan5U4cl4WIgh8CFtBdDFgMnp+rcbFwn9/3dC2BBk1/FaQ
 NtEiqDnxlAvStWDqeb5x3Pa6g16VE4NcSJNNJ1/l9AmLBnqLUmUwkFHDny9k80PhNQxZkHa0g
 oCkDaw74V66rWisz9Qwdd6hvcFbexwSjSy10Zh51au8d8BAgJRntdlj38KzEKCxBVBZz1gjTJ
 KhyMP19KDp4mnJfBIUr3BuQpfOqcIQZsGk3BOdw+gvQmvzIt3G4I4JdHqCI3NWhkT0rUJK1sd
 /cviyJs/BeAhRQqn8jVGtwWKLulSONrboSwAk0yBATCH2dyg+mLb9nVteQ2HbUNpyfgIZjI4B
 exS2XOZDBlsVpBlTVIsSQrwKJVM59o7wWPRJpK+wiOvTtAVHq9/0F0Oydkgz/7xbwQFgCIHrE
 LzFSDnspbx2lDGWuKThZOmgIHLUqbx1frq7NrzJqLDumD5D9Lal886ZTwgFxvNoBAaEfnWeye
 j6OokMp9NAwPxcDz1Cmg/vWS/I3YfG+XtrTDH+9Bz3+gRwEVZdcmU/nco2aY01zWH20YFmhOy
 N2BW1qAvS2DDi/8eyg32KDAISykYOY4HH1aKYHkYq/4vJ33F+Q4mFhEuaEA6fTQkfv5dYAxPC
 9pH19FCLDi44ABg7xJ/jUpBWZ4EfGWzLfbOkEWnmdI/bXoUr1VLB5EipyOz7wPEhcVEVG/HIn
 BBVg9hY0drub8f3JxwdWigikeNmp1J8oVEgwyUv3tfqGlpnDPFzJ4LrHZu9Cs/aE2GBfWW3xI
 A5s3223gofDpygTo65bekAeYfpd6sKvVFE60Ji5+I09AWhcaimCoHsik5KArVEC2/n8Ihmsia
 YBV90BuKrB8gJxCrXPDIbp2ZzzY/qOTh9s2U2nH+OpPH2IBoyw+5fa8XwBQEETo8o47HzdJ67
 eVrzChuqG3K022PePTzBRdnqzLbkEBbVcN1X50CWR/dkbk1xEOcZ0SouqlwEba+6XTK0XE2fs
 hUvnjNbC+LsikwnjbsdSoh6r+gEhSR8/LN0eDtpdx902cKYmT4MruRothfEK0JLVBzVxuuxQz
 7gPpRmc3qUe3ADipOABFDY6jSzDBSziJyt3oSkp6I6Fwq5qKUdl25V5TE7kqB5jpnStauPyPe
 VaWXiZQVdRw1YDr8P6HmSoXo7W5d1byudgdLrukdVNF1B3bDDkv4wQThDwBoFaXl2JGOJqPqJ
 tvNcvAnM8/5YSESjo3Ap4PQt3t+38wgpjDTkO8TBSSMb5ZGjafeNOPJ12gOYZ2eiM6V9JptJk
 5Hz7QbkylcpPBEoEFo8XivLtiaJsJrHJP+QzL0iU4YcB93iwLmUosIXps9losDSIXMktrvaF9
 +354n+bxwEFtC0vDbeRlPeuDDM2XVQTvd6e92QF+IR8CiEvTkleVpS443r1z3c94qR+JNRQ15
 fEDhQh3o2vyu2ViUkD9jF+394Xinq9Eoup6dWrit9ivh1avCpmI3mDh8pGhG5OHc4/WACSLTO
 StQDwcM7VG+NlJOlnXGeQoWDW4jE5llXMvjwmFnxyQbvhzJ28fCrZxOu3ENO8/fWEwb5cY303
 i14z7ujVT0Tbnw8nymxqBMVCwxumwaQ5nqusxeKcI1Vr1S3Ud0p4EYHBJXxfjOBdU14pqr2qx
 +PJRg03g535+1L5TMInsxN3eqqe/20s3Ad/8D6dqeE/94OC7ICQrpi99Blo5nzUy78SxN30rY
 2Ohvop+f2llTYRKrN3gtH7J7qDXXcIRJWErl6tq/vMptDxU7LJGEkeMfqhTKncyUBEoBdlpi6
 KDfVP7UkYrBda5j5e9vo2V3KA6igHNXOtC6VH5uE5lI4CHc/oqEBh8HlKC2YV6jFxb+7WIUpP
 0nyLRsvZ+kibSj6tWuaV5bqWlWjXBGGQbPmAwbYFhbeLB8cuvUZ08MnKWrAzZqefDvgHqvdJ/
 ebCnmUJKUpJH8z8gaLvYiP8VKJXtDWM2xnbEDQoCCzfbZ8BDxoVLa+jKTI6tAbOQWn948xhUT
 g1bss1M9lhlpoCVkgXf28t6kTPwkFE84/VpG5lIxZeZUX9/YXGnt6MA6NAqiMWU+uF0vTV0sE
 m0iNsWsqvhfZ5TBW87mHGrhK/oa6Q6lO3FAogM4+FijrisjKPgajFLGMUoFF5mIyuIPTAR5fI
 ZSFgc/+9HnipuVI/gFp/ZGnQeYqVFY5ek/SU7YVEUvJM8zx05mpzd5n6u836ZA7oqkQOjw9++
 OsF96n/0tQLpAbVKaRN9rQgEyUDc+X2li23Aq361K5j3JljUDrVknTRF2tzPxnZcgl0lowWSX
 GkQCmr/pulnJdHBigN3mOP6A8k+L1beiltIOubViua/s8QG7coLY3LhWUNPmXCRwd3vIYmaaj
 KyLTj9Uoa+AkGN85XyGYltWZdr0Dvlx64wzeAhr4FUPpZR57ALnx+GSqqkd2eqtnc3SF/LuMh
 KYUX26KKRfcAxFZ7x/NVJtiHjmKllJH86D5VB8533/fPWRAII88bEo5M9HO4wgtMGyqrvR3Fn
 wALhtHyyfCQBdLmTDevK3LoCSU8w3rhO1ikBjfCmjsSHyYmJRCI6OOrTiZG5ebH6/LqePEAe5
 2NqiKdjqjwc2/APgMlExqy5wUvVCbrxaCkClHD8J09sxOligwXn/HZozFMRSDKhHqI+8LBtCf
 3NM1zM98QpnBuGIGdHV7MjgVyRDJ055o2lSNclLtju3QNv9CBFxjysG/wjIizJaudt88zfOLx
 gB+T0nCyixFdgr1mr0BLF1OL5pWZEWC6QBO5JFBcb+KOK8a8H388Z2T0Hnumq42FohrTk1wzA
 C91eWa+JLFtYsbQj1AVVpZ+IT6OekmgHbT5ZGayZ9ggi987wbuJMFKKw+PcssZqNYDwVs6pf9
 9HKyaYQ6FBXKRlqU8/bjZcmObKl+M0V4Ct0Sc89h2AwwmMAQozsQD2EygK55UBqurUjIoqiTd
 AQkrh32mRQWH52Qki9wxMdvrKN7igEsdowDwsXEBffH5hHSstxPhiB6OLTjWdTA0HRIrFA12G
 CiU9Rdgan/ecVkwtsjethP7Jrxq4eGjxQlzpNgCK4DGixW/i9tD9N+o5oAzteW8G+RTokiuiw
 i2XzyWOTAIbLKCz4S5kvDjtiJbmyv95m7zKLyeK9Dne95GBkp2/M0gi2xwEphdTBbLZG4WupA
 cTDF+eD9nYm7CCTaJEIF9/i473VEQMg5dvEEL24wwkAO8uEMfwo73GYSmQkRMJDb1ojYEEt/U
 ahlnjLi5gWpAn+ejetjrYzEa/jKG4RLDJw2PWLxLCNx5u0OQI9Xw89gA9EKtN3SFLOPyZvKHV
 dqCwIHmo4GD6f3dyxWXmfOYIJVtO4eEew9LcwBxrg2nTaqvJIZEU1OEjxMFCQtwgaavd0rDGt
 EMx4yVmE89NmDI0WzdD+/df97N6OoFM6BBseJUhIbArEb2UwR5SVRqx0qjdCHDDwcPy352ZIr
 pEtv4gP8R0TUVaAUG4royDvTKX7Z4kaz2OHV0bNZQwX9muxVjRaX7Bqxd8rmbJwdBYu0ZSj2P
 7xhzFbAjK6MfgYKuOmio5cVvd1jq4lAc7BgjiWnlc60cnP07vq6wZjDZ7FkUlRzEojKtDM9gm
 RLhkqso+QP0aOy76WFuChK0qCP8vuzf/apUPILhsYwiil8rOqQtxAEZeKRlNVpVaY3B1AZt8r
 JfLdaNnJW34Ms4uzIAZMoA2yMBgyQi8OBF/W0fPqidUbRLMATJcWYvoVmZxcHnwiWBAnIwWBI
 OvGV0ZwUEnGIYxmzSuk63mnVYSIEDN+i5c8a4WzG2jVy7FLmTOsbMymuG5ZjNHTwVIw6heFK2
 IhqT7aOnF+jat6XM784RaeIwtEuusfrO44r2Xt/SH3YL/v6yqYPUKyC/AgHeJxkgw2Cn4uz8G
 ZcPzymZhOQTR3yzvwrOKXqkfbkf6hhm1hpUMLIzyGcOAhQilmHYwMsZsGXLMFjcbxz40ImTl7
 tpk9IW/TanjI9ex9Rtcc7zEviX31YZRHcdDcLctYj5zHp5KtMvV04diVbCMI4G/amCmBkQUcg
 WV8dEnPcfY3HHS4tM+B/J1Uqrd3y85mJOXiDu/uQixe0hV0BOS8i5v8hRJPD+tSbEcBruOUaf
 zVaBEf9nLtBOPZqCTj1P7Bo9Eyxk9bXQ53Kr7ga+Lf2ZnjeyQBIOefoXt506pU1wNUKFxB/Ws
 gY+k8VyFkKv8uSRdnB2ILkLA0UIg2I9QYkBxIzmnDMYSCFF+LVPMm2ITO4jTVIb/fELokGE5q
 sXvCYPuQwn4NDCyDXAVgdGSX+0Z+Y6tElQ1x/kaFM1WfO3joOY3WHsoF4rsR4pZJQgOCuITYA
 dz+DiWf3AP4bp3lacFizNd+gXIkK+jU7i8BW40WbFneWrkpG76sOSQrTqEwPvBottdoRN/t3V
 XEHMe8xhinWm85TcElcrVGB9fP8yVKFC4UB0Dyl3Ev5BLJX0FaN05EQKQpFcZlderfyX7I0Qb
 6IAnrJMUQKJf06PjLo8r+5OqbjEKLArqw00HUUwuck+REL3LGPVIdyl9vNhIl4DdJZOapO0hu
 u9UZUuAF5vYpevnlsWhXZC3WRztYoKqeuPB+NEh1Ei2WS8S2xqbdb0uYb7LI1/L+9KPeZTsH6
 dAQ/ITOBkpX6fRTLBilLr/h9NZ53K1FATwN7iW1hEhV8MXg+lHWQqXxaYfOkrCm5iVfrbs3l1
 yGFkYeMqQpCABFkXTWC2hKQJJwjxyG4ZTK9+DORqkTt13F98S5CcdwvbZENGU95iyA0Niv2Yg
 t4BjZ9YvvF2iaz5o79BV763hdiplUa7pIPUhdMFrc06MCy+TEm9o86ghzKieScae4igMLtKXi
 DuxQw2K+j6E05ba6vT+oqUEtq3UR93uzfZZvLwdQ513b8h6qfUsgM+iA5A4QrQKPcHcU3nA5S
 bFk2/ZlMIxTXChOmqQQ3yFrXfLc+C/bIZTGNtBS8jMys4vNEgjXrU4T6YTlkYz+eORIY4tfsa
 TIMxIpqpAAOCFO9ztWSV4q/3572poj3IcKxeX3SS2pLE18PcdefPOPXx4T4hmPLEZ4pvg1ufM
 vaaWix8W8lzuB15rmI/CFFc8/p+nPdTu6FJ4BF/DWVVdViV9eEhnkDnc6C67UxpNfeQuYoQk5
 fmJPyWNc93o7kiTf/TnAMZzdL4iMnWhepHwBuutQ39KOJGg9p6BMu+8qIoD01DgH9nVm0m2lE
 Tgj9Zfeb2KIAx8Jjl1tCL5ADT7hHH7NEGKc4YUigQ5oZDRbucXbyRQARJgROpCsHcWZ4tKT98
 2d2tzk35snBhwlKOxtInYzEBPmPqi0i4NYt87PNjERyqKCP6CaRgLS/vIGwoCtP3x4KYyiH6+
 gZ0YmyrrTkP0dNFap2TUBgfC7EFZ82OXcDylWfit7RIDw5NHb9rUszw1a2UhTNY8YAswscU8c
 qrMUNiE6HeyrrLojLRhWDjdrJxZNkPM1hBXueyg3iOZr8B9INuzmy6cyP48Nkgh7fJb5aTLtD
 u25s3N8eRusUzF3HlUJcCD65X/Zwmvegpe2lTQANzR/V3yIIiPDSYiZKk5SzRcP7tnij7SqnP
 NVHkgMrYO4YNvhC/nR84x+WJuzft3/4HrfmpfGGc0UH2/YGPC3rWby4c7fbfjjC79iR20enIG
 oONTaCyHlMd7Gtx5XrmEC6+sqH4xBXqrvo/g/4JtgLguuWaOAHd7PYM+C6ccoIs22hx97Ghnl
 UkgKTEMPFbspN4acc0zazVbfPbfTIwbRIq2mdmXl2JoGPycH6bNNs/Y+SUTqy0nMZbyKgG4Kj
 kccLG8Io3PQucg4CNuaBTVM7ZpZF6zwqFKFK/E0t/N05LYoAtmWSe/2+urLi8tFmiBg50M9GI
 i3MLWo+FQ+wBuSa+GxAzKXgd2HnBDjRebOPJRbt8OJ7qaHYuUR1M8MN8LBdgcDXlFcSQe3wiM
 I+Lo1DFrBbzj+2rM5SR16s7B0v02jynelboSJ1Cg+sOG7zu8w5Mtm9CYPedCqKPu0FyWpe4oy
 bM2ye2uLmjhWAJeBwE5eSUVpVZnvEP4aqQCjEV+gXkZp2fE3D6EQNX8O5xk/3T8UvBQsoWZAk
 zzSJCVlukuVtKglyqshiD+VWTQZB8E6WZPZx+DnlIDxT+UF9Kyd4XTyTODABUBIwRQ4oyWsLR
 6ynEZDLNA4vqo/6RxmL9lWOnvk1C9TBFnpGnJMTR6WulPmHlx0xx2TSqcsN6XXwymYUAP8OQe
 rDhZrMCtIvAMb5+LEOffZ87Blc5go7MQDgjiGnwI3y4RhOQmhNDiZtGtbs6ImqSje8JsOx2Xa
 Ks18JcwePtSRIlmPziwSkLamacDcyUs0HcHOlQJzJVdQPFRycZBtEC4SsfsV6DffaPfycct2Q
 nmStgo7tSMNgjQDVxIbT4m/eOzeWcQklgkWoGH+yiCoq+Qd0C08dI6Van4AF3Rafqv/oqnSIc
 m0IhEzuLaSjo6t8+XXMlZeTOot6t7P5+seQp8sNLmqU9+eR7WofWZZxFy8HkYpWyaISq5RF2j
 OKBuS2liMVQ5kE7YeIJxSH8V/chLXKL+Peo6yyhLO2OEAYyOFddqPrzmAWl7Ucv+la2EZlFN3
 3C/a9IUxMebYwsjQP+kzQMRjHGqsguAuGxpl9znLf8GkCN+ZBRBcqEH6qpyg45kvhnvJakuBk
 46B2F+QAYOk1UXCY7QnSQg5B4F7YXHwN/QBlhx+mxHZkCmgHR13widU13ia+vU4ail4OEbHP+
 lrB6V0TcCmXNWe+aCUqbxoB3UPEj245m55iGF4Rj12npu+OayASApGoQL3T8dS7U46rvdeir7
 qMDizysbjOcznqQmLxgVwIykH/+cDu+hD592eBSAubdBVpFy+nm3G0QloTezwSoYi14ztQedV
 nKcnaPxh6yeJU9UVnIa7W7TPGQakhfLq5hDhwH9VmToB+FX/MpX/oxQb4yauJXZGTWAl12w+B
 /g1YjbwRS+VL7/3k9CmweOX7Qd9YuHZb/MvG97bLnM8iD8UMCHUqWivfZqWdPrm+UtlMWEglP
 w5Ah5Zs6x4BpUjts3mkwUjWDOyFpolfsobeq/2ehgOKHG7JLoRIuUHL4pA103CC17xmNPnvnf
 RBbJyUxwGl1kHyxV28RyoHfDYtT421nZ6MR+0JNbZ/jLz2YA6TS+sWh+EAi2to5r12ZjG3Rs/
 OwCS/So2z6468X7Pg9ORc9B10pEeTun2KdviLHMSULsdNO4SZ1Ahl345buxUXr3lkzha59yro
 BmSkcTXfO9oUqTwSFEg==

This is a multi-part message in MIME format.

--nextPartKf3tJaRQRNylFnfE9oQh0g
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Thursday, 3. Dezember 2026 18:28:10 CET Mika Westerberg wrote:
> On Thu, Dec 03, 2026 at 06:22:15PM +0100, Achim L=C3=B6bbert wrote:
> > The patch does not apply for some reason, at least partly. Same result =
for
> > gentoo git-sources (7.4-rc5) as well as on the git respository you
> > specified:
> >=20
> > $ git clone https://git.kernel.org/pub/scm/linux/kernel/git/westeri/
> > thunderbolt.git
> > $ cd thunderbolt
> > $ patch -p1 --dry-run < ~/work/patches/linux-usb/0002-thunderbolt-Re-pl=
ug-
> > ASM4242-DP-tunnels-once-system-r.patch
> > checking file drivers/thunderbolt/tb.c
> > Hunk #1 succeeded at 3134 (offset -32 lines).
> > Hunk #2 FAILED at 3225.
> > 1 out of 2 hunks FAILED
> >=20
> > Wonder why hunk #1 succeeds and #2 fails and thought better ask before
> > strange results are generated.
>=20
> You need to check out the "next" branch:
>=20
>  $ git checkout next
>=20
> then apply the patch.

Thanks, that applies and builds now.
Testing from console without kde-plasma/wayland:

=46irst 'cat mem | sudo tee /sys/power/state' resulted in: Device or resour=
ce=20
busy, monitor went dark and entered power saving mode. PC stayed on. No clu=
e=20
why.

Second try: PC fall asleep and monitor entered power saving mode. After=20
keypress PC resumed but screen stayed black in power saving, even after=20
multiple key presses and waiting for a minute.

In both cases I had to remotely ssh and manually active my hook script and =
run=20
it twice (pre/unbind & post/bind) to make the monitor wake up again. Log=20
attached.

DP2/status was disconnected in last case. I think it was connected with las=
t=20
log yesterday.

--nextPartKf3tJaRQRNylFnfE9oQh0g
Content-Disposition: attachment; filename="tb-resume-bug-dmesg.11.txt"
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"; name="tb-resume-bug-dmesg.11.txt"

[    0.000000] Linux version 7.4.0-rc5-x86_64 (root@dt8) (x86_64-pc-linux-=
gnu-gcc (Gentoo 16.2.1_p20260926 p1) 16.2.1 20260926, GNU ld (Gentoo 2.47 =
p1) 2.47.0) #2 SMP PREEMPT_DYNAMIC Thu Dec  3 19:06:44 CET 2026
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
0x97d5e000 SMBIOS=3D0x8da1c000 SMBIOS 3.0=3D0x8da1b000 MEMATTR=3D0x833de01=
8 ESRT=3D0x85a03118 RNG=3D0x97e22018 TPMEventLog=3D0x81c31018=20
[    0.000000] random: crng init done
[    0.000000] efi: Remove mem296: MMIO range=3D[0xe0000000-0xefffffff] (2=
56MB) from e820 map
[    0.000000] e820: remove [mem 0xe0000000-0xefffffff] device reserved
[    0.000000] efi: Remove mem297: MMIO range=3D[0xf7000000-0xfedfffff] (1=
26MB) from e820 map
[    0.000000] e820: remove [mem 0xf7000000-0xfedfffff] device reserved
[    0.000000] efi: Not removing mem298: MMIO range=3D[0xfee00000-0xfee00f=
ff] (4KB) from e820 map
[    0.000000] efi: Remove mem299: MMIO range=3D[0xfee01000-0xffffffff] (1=
7MB) from e820 map
[    0.000000] e820: remove [mem 0xfee01000-0xffffffff] device reserved
[    0.000000] efi: Remove mem301: MMIO range=3D[0x1060000000-0x10801fffff=
] (514MB) from e820 map
[    0.000000] e820: remove [mem 0x1060000000-0x10801fffff] device reserve=
d
[    0.000000] DMI: SMBIOS 3.8.0 present.
[    0.000000] DMI: Gigabyte Technology Co., Ltd. X870 AORUS ELITE WIFI7 I=
CE/X870 AORUS ELITE WIFI7 ICE, BIOS F13e 10/19/2026
[    0.000000] DMI: Memory slots populated: 2/4
[    0.000000] tsc: Fast TSC calibration using PIT
[    0.000000] tsc: Detected 4200.253 MHz processor
[    0.000068] e820: update [mem 0x00000000-0x00000fff] System RAM =3D=3D>=
 device reserved
[    0.000069] e820: remove [mem 0x000a0000-0x000fffff] System RAM
[    0.000074] last_pfn =3D 0xfde300 max_arch_pfn =3D 0x400000000
[    0.000077] MTRR map: 7 entries (3 fixed + 4 variable; max 20), built f=
rom 9 variable MTRRs
[    0.000079] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- W=
T =20
[    0.000229] last_pfn =3D 0x9a000 max_arch_pfn =3D 0x400000000
[    0.002514] esrt: Reserving ESRT space from 0x0000000085a03118 to 0x000=
0000085a03150.
[    0.002520] e820: update [mem 0x85a03000-0x85a03fff] System RAM =3D=3D>=
 device reserved
[    0.002545] Using GB pages for direct mapping
[    0.003549] printk: log buffer data + meta data: 1048576 + 3670016 =3D =
4718592 bytes
[    0.003550] printk: early log buf free: 257240(98%)
[    0.003551] Secure boot enabled
[    0.003553] ACPI: Early table checksum verification disabled
[    0.003555] ACPI: RSDP 0x0000000097D92014 000024 (v02 ALASKA)
[    0.003557] ACPI: XSDT 0x0000000097D91728 00012C (v01 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003560] ACPI: FACP 0x0000000097FE7000 000114 (v06 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003563] ACPI: DSDT 0x0000000097F63000 079C80 (v02 ALASKA A M I    0=
1072009 INTL 20230628)
[    0.003564] ACPI: FACS 0x0000000097D8E000 000040
[    0.003565] ACPI: _SDM 0x00000000988BA000 000055 (v03 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003566] ACPI: HWIN 0x0000000097FFE000 00006C (v00 GBT    AMD      0=
0050000 AMI  01000013)
[    0.003567] ACPI: SSDT 0x0000000097FF2000 00B10F (v02 GBT    GSWApp   0=
0000001 INTL 20230628)
[    0.003568] ACPI: SSDT 0x0000000097FE9000 00837C (v02 AMD    Splinter 0=
0000002 MSFT 04000000)
[    0.003570] ACPI: SSDT 0x0000000097FE8000 000221 (v02 ALASKA CPUSSDT  0=
1072009 AMI  01072009)
[    0.003571] ACPI: FIDT 0x0000000097FE1000 00009D (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003572] ACPI: MCFG 0x0000000097FE0000 00003C (v01 ALASKA A M I    0=
1072009 MSFT 00010013)
[    0.003573] ACPI: HPET 0x0000000097FDF000 000038 (v01 ALASKA A M I    0=
1072009 AMI  00000005)
[    0.003574] ACPI: WDRT 0x0000000097FDE000 000047 (v01 ALASKA A M I    0=
1072009 AMI  00000005)
[    0.003575] ACPI: FPDT 0x0000000097FDD000 000044 (v01 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003576] ACPI: VFCT 0x0000000097FE2000 004284 (v01 ALASKA A M I    0=
0000001 AMD  33504F47)
[    0.003578] ACPI: SSDT 0x0000000097F5C000 00547E (v02 AMD    AMD CPU  0=
0000001 AMD  00000001)
[    0.003579] ACPI: BGRT 0x0000000097F62000 000038 (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003580] ACPI: TPM2 0x0000000097F5B000 00004C (v04 ALASKA A M I    0=
0000001 AMI  00000000)
[    0.003581] ACPI: SSDT 0x0000000097F5A000 000CDE (v02 AMD    OEMACP   0=
0000001 INTL 20230628)
[    0.003582] ACPI: WPBT 0x0000000097E4E000 000034 (v01 ALASKA A M I    0=
0000001 GBT  25021100)
[    0.003583] ACPI: SSDT 0x0000000097E40000 00D2AE (v02 AMD    DISCUSB4 0=
0000002 INTL 20230628)
[    0.003585] ACPI: SSDT 0x0000000097E3F000 0006D4 (v02 AMD    CPMWLRC  0=
0000001 INTL 20230628)
[    0.003586] ACPI: SSDT 0x0000000097E3D000 00169E (v02 AMD    CPMDFIG2 0=
0000001 INTL 20230628)
[    0.003587] ACPI: SSDT 0x0000000097E3A000 002AA6 (v02 AMD    CDFAAIG2 0=
0000001 INTL 20230628)
[    0.003588] ACPI: SSDT 0x0000000097E30000 0098A6 (v02 AMD    CPMCMN   0=
0000001 INTL 20230628)
[    0.003589] ACPI: SSDT 0x0000000097E2D000 0026D3 (v02 AMD    AOD      0=
0000001 INTL 20230628)
[    0.003590] ACPI: MHSP 0x0000000097E2C000 0000C8 (v04 AMD    AGESA    2=
0505348 ?    00000001)
[    0.003591] ACPI: SSDT 0x0000000097E2B000 0000E5 (v02 MSFT   MHSP     0=
0000004 INTL 20230628)
[    0.003593] ACPI: WSMT 0x0000000097E2A000 000028 (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003594] ACPI: APIC 0x0000000097E29000 00015E (v06 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003595] ACPI: IVRS 0x0000000097E28000 0001FE (v02 AMD    AmdTable 0=
0000001 AMD  00000001)
[    0.003596] ACPI: SSDT 0x0000000097E27000 000500 (v02 AMD    MEMTOOL0 0=
0000002 INTL 20230628)
[    0.003597] ACPI: SSDT 0x0000000097E26000 0009D0 (v02 AMD    CPMMSOSC 0=
0000001 INTL 20230628)
[    0.003598] ACPI: SSDT 0x0000000097E25000 00047C (v02 AMD    AMDWOV   0=
0000001 INTL 20230628)
[    0.003600] ACPI: SSDT 0x0000000097E24000 000FFD (v02 AMD    CPMACPV5 0=
0000001 INTL 20230628)
[    0.003601] ACPI: SSDT 0x0000000097E23000 00044E (v02 AMD    AmdTable 0=
0000001 INTL 20230628)
[    0.003602] ACPI: Reserving FACP table memory at [mem 0x97fe7000-0x97fe=
7113]
[    0.003602] ACPI: Reserving DSDT table memory at [mem 0x97f63000-0x97fd=
cc7f]
[    0.003603] ACPI: Reserving FACS table memory at [mem 0x97d8e000-0x97d8=
e03f]
[    0.003603] ACPI: Reserving _SDM table memory at [mem 0x988ba000-0x988b=
a054]
[    0.003604] ACPI: Reserving HWIN table memory at [mem 0x97ffe000-0x97ff=
e06b]
[    0.003604] ACPI: Reserving SSDT table memory at [mem 0x97ff2000-0x97ff=
d10e]
[    0.003605] ACPI: Reserving SSDT table memory at [mem 0x97fe9000-0x97ff=
137b]
[    0.003605] ACPI: Reserving SSDT table memory at [mem 0x97fe8000-0x97fe=
8220]
[    0.003605] ACPI: Reserving FIDT table memory at [mem 0x97fe1000-0x97fe=
109c]
[    0.003606] ACPI: Reserving MCFG table memory at [mem 0x97fe0000-0x97fe=
003b]
[    0.003606] ACPI: Reserving HPET table memory at [mem 0x97fdf000-0x97fd=
f037]
[    0.003607] ACPI: Reserving WDRT table memory at [mem 0x97fde000-0x97fd=
e046]
[    0.003607] ACPI: Reserving FPDT table memory at [mem 0x97fdd000-0x97fd=
d043]
[    0.003607] ACPI: Reserving VFCT table memory at [mem 0x97fe2000-0x97fe=
6283]
[    0.003608] ACPI: Reserving SSDT table memory at [mem 0x97f5c000-0x97f6=
147d]
[    0.003608] ACPI: Reserving BGRT table memory at [mem 0x97f62000-0x97f6=
2037]
[    0.003609] ACPI: Reserving TPM2 table memory at [mem 0x97f5b000-0x97f5=
b04b]
[    0.003609] ACPI: Reserving SSDT table memory at [mem 0x97f5a000-0x97f5=
acdd]
[    0.003609] ACPI: Reserving WPBT table memory at [mem 0x97e4e000-0x97e4=
e033]
[    0.003610] ACPI: Reserving SSDT table memory at [mem 0x97e40000-0x97e4=
d2ad]
[    0.003610] ACPI: Reserving SSDT table memory at [mem 0x97e3f000-0x97e3=
f6d3]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97e3d000-0x97e3=
e69d]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97e3a000-0x97e3=
caa5]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97e30000-0x97e3=
98a5]
[    0.003612] ACPI: Reserving SSDT table memory at [mem 0x97e2d000-0x97e2=
f6d2]
[    0.003612] ACPI: Reserving MHSP table memory at [mem 0x97e2c000-0x97e2=
c0c7]
[    0.003613] ACPI: Reserving SSDT table memory at [mem 0x97e2b000-0x97e2=
b0e4]
[    0.003613] ACPI: Reserving WSMT table memory at [mem 0x97e2a000-0x97e2=
a027]
[    0.003614] ACPI: Reserving APIC table memory at [mem 0x97e29000-0x97e2=
915d]
[    0.003614] ACPI: Reserving IVRS table memory at [mem 0x97e28000-0x97e2=
81fd]
[    0.003614] ACPI: Reserving SSDT table memory at [mem 0x97e27000-0x97e2=
74ff]
[    0.003615] ACPI: Reserving SSDT table memory at [mem 0x97e26000-0x97e2=
69cf]
[    0.003615] ACPI: Reserving SSDT table memory at [mem 0x97e25000-0x97e2=
547b]
[    0.003616] ACPI: Reserving SSDT table memory at [mem 0x97e24000-0x97e2=
4ffc]
[    0.003616] ACPI: Reserving SSDT table memory at [mem 0x97e23000-0x97e2=
344d]
[    0.004818] ACPI: PM-Timer IO Port: 0x808
[    0.004822] ACPI: LAPIC_NMI (acpi_id[0xff] high edge lint[0x1])
[    0.004835] IOAPIC[0]: apic_id 32, version 33, address 0xfec00000, GSI =
0-23
[    0.004839] IOAPIC[1]: apic_id 33, version 33, address 0xfec01000, GSI =
24-55
[    0.004840] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
[    0.004841] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 low level)
[    0.004843] ACPI: Using ACPI (MADT) for SMP configuration information
[    0.004844] ACPI: HPET id: 0x10228201 base: 0xfed00000
[    0.004849] e820: update [mem 0x82861000-0x828b7fff] System RAM =3D=3D>=
 device reserved
[    0.004856] CPU topo: Max. logical packages:   1
[    0.004856] CPU topo: Max. logical nodes:      1
[    0.004856] CPU topo: Num. nodes per package:  1
[    0.004858] CPU topo: Max. logical dies:       1
[    0.004858] CPU topo: Max. dies per package:   1
[    0.004861] CPU topo: Max. threads per core:   2
[    0.004861] CPU topo: Num. cores per package:     8
[    0.004861] CPU topo: Num. threads per package:  16
[    0.004862] CPU topo: Allowing 16 present CPUs plus 0 hotplug CPUs
[    0.004874] PM: hibernation: Registered nosave memory: [mem 0x00000000-=
0x00000fff]
[    0.004875] PM: hibernation: Registered nosave memory: [mem 0x000a0000-=
0x000fffff]
[    0.004876] PM: hibernation: Registered nosave memory: [mem 0x099ff000-=
0x09ffffff]
[    0.004876] PM: hibernation: Registered nosave memory: [mem 0x0a200000-=
0x0a23bfff]
[    0.004877] PM: hibernation: Registered nosave memory: [mem 0x0b000000-=
0x0b020fff]
[    0.004878] PM: hibernation: Registered nosave memory: [mem 0x82861000-=
0x828b7fff]
[    0.004879] PM: hibernation: Registered nosave memory: [mem 0x85a03000-=
0x85a03fff]
[    0.004880] PM: hibernation: Registered nosave memory: [mem 0x87c2c000-=
0x97ffefff]
[    0.004880] PM: hibernation: Registered nosave memory: [mem 0x988ba000-=
0x988bafff]
[    0.004881] PM: hibernation: Registered nosave memory: [mem 0x99e84000-=
0x99e85fff]
[    0.004882] PM: hibernation: Registered nosave memory: [mem 0x99ffa000-=
0x99ffcfff]
[    0.004883] PM: hibernation: Registered nosave memory: [mem 0x9a000000-=
0xffffffff]
[    0.004884] [gap 0xa0000000-0xfedfffff] available for PCI devices
[    0.004885] Booting paravirtualized kernel on bare hardware
[    0.004887] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: =
0xffffffff, max_idle_ns: 19112604462750000 ns
[    0.011810] Zone ranges:
[    0.011810]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
[    0.011811]   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
[    0.011812]   Normal   [mem 0x0000000100000000-0x0000000fde2fffff]
[    0.011813]   Device   empty
[    0.011813] Movable zone start for each node
[    0.011813] Early memory node ranges
[    0.011813]   node   0: [mem 0x0000000000001000-0x000000000009ffff]
[    0.011814]   node   0: [mem 0x0000000000100000-0x00000000099fefff]
[    0.011815]   node   0: [mem 0x000000000a000000-0x000000000a1fffff]
[    0.011815]   node   0: [mem 0x000000000a23c000-0x000000000affffff]
[    0.011815]   node   0: [mem 0x000000000b021000-0x0000000087c2bfff]
[    0.011816]   node   0: [mem 0x0000000097fff000-0x00000000988b9fff]
[    0.011816]   node   0: [mem 0x00000000988bb000-0x0000000099e83fff]
[    0.011816]   node   0: [mem 0x0000000099e86000-0x0000000099ff9fff]
[    0.011817]   node   0: [mem 0x0000000099ffd000-0x0000000099ffffff]
[    0.011817]   node   0: [mem 0x0000000100000000-0x0000000fde2fffff]
[    0.011818] Initmem setup node 0 [mem 0x0000000000001000-0x0000000fde2f=
ffff]
[    0.012112] On node 0, zone DMA: 1 pages in unavailable ranges
[    0.012135] On node 0, zone DMA: 96 pages in unavailable ranges
[    0.012333] On node 0, zone DMA32: 1537 pages in unavailable ranges
[    0.012353] On node 0, zone DMA32: 60 pages in unavailable ranges
[    0.015088] On node 0, zone DMA32: 33 pages in unavailable ranges
[    0.015232] On node 0, zone DMA32: 33747 pages in unavailable ranges
[    0.015262] On node 0, zone DMA32: 1 pages in unavailable ranges
[    0.015265] On node 0, zone DMA32: 2 pages in unavailable ranges
[    0.015265] On node 0, zone DMA32: 3 pages in unavailable ranges
[    0.099102] On node 0, zone Normal: 24576 pages in unavailable ranges
[    0.099133] On node 0, zone Normal: 7424 pages in unavailable ranges
[    0.099141] setup_percpu: NR_CPUS:64 nr_cpumask_bits:16 nr_cpu_ids:16 n=
r_node_ids:1
[    0.099326] percpu: Embedded 61 pages/cpu s212992 r8192 d28672 u262144
[    0.099329] pcpu-alloc: s212992 r8192 d28672 u262144 alloc=3D1*2097152
[    0.099331] pcpu-alloc: [0] 00 01 02 03 04 05 06 07 [0] 08 09 10 11 12 =
13 14 15=20
[    0.099343] Kernel command line:  dolvm crypt_root=3DLABEL=3Ddt8-luks r=
oot=3DLABEL=3Ddt8-root resume=3DLABEL=3Ddt8-swap log_buf_len=3D1M drm.debu=
g=3D0x106 thunderbolt.dyndbg=3D+p
[    0.099395] Unknown kernel command line parameters "dolvm crypt_root=3D=
LABEL=3Ddt8-luks", will be passed to user space.
[    0.100305] Dentry cache hash table entries: 8388608 (order: 14, 671088=
64 bytes, linear)
[    0.100664] Inode-cache hash table entries: 4194304 (order: 13, 3355443=
2 bytes, linear)
[    0.100733] software IO TLB: area num 16.
[    0.102223] Built 1 zonelists, mobility grouping on.  Total pages: 1615=
2680
[    0.102225] mem auto-init: stack:off, heap alloc:off, heap free:off
[    0.153917] SLUB: HWalign=3D64, Order=3D0-3, MinObjects=3D0, CPUs=3D16,=
 Nodes=3D1
[    0.153980] Dynamic Preempt: full
[    0.154031] rcu: Preemptible hierarchical RCU implementation.
[    0.154031] rcu: 	RCU restricting CPUs from NR_CPUS=3D64 to nr_cpu_ids=
=3D16.
[    0.154032] 	Trampoline variant of Tasks RCU enabled.
[    0.154032] 	Tracing variant of Tasks RCU enabled.
[    0.154033] rcu: RCU calculated value of scheduler-enlistment delay is =
10 jiffies.
[    0.154033] rcu: Adjusting geometry for rcu_fanout_leaf=3D16, nr_cpu_id=
s=3D16
[    0.154043] RCU Tasks: Setting shift to 4 and lim to 1 rcu_task_cb_adju=
st=3D1 rcu_task_cpu_ids=3D16.
[    0.161944] NR_IRQS: 4352, nr_irqs: 1096, preallocated irqs: 16
[    0.162143] rcu: srcu_init: Setting srcu_struct sizes based on contenti=
on.
[    0.162173] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffff=
ff, max_idle_ns: 19112604462750000 ns
[    0.162322] Console: colour dummy device 80x25
[    0.162324] printk: legacy console [tty0] enabled
[    0.162500] ACPI: Core revision 20260408
[    0.162904] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff,=
 max_idle_ns: 133484873504 ns
[    0.162924] APIC: Switch to symmetric I/O mode setup
[    0.162927] AMD-Vi: Force device table to maximum size
[    0.163145] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID00, rdevid:0xa0
[    0.163147] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID01, rdevid:0xa0
[    0.163149] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID02, rdevid:0xa0
[    0.163150] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID03, rdevid:0x98
[    0.163151] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID04, rdevid:0x98
[    0.163152] AMD-Vi: Using global IVHD EFR:0x246577efa2254afa, EFR2:0x0
[    0.164524] ..TIMER: vector=3D0x30 apic1=3D0 pin1=3D2 apic2=3D-1 pin2=
=3D-1
[    0.212927] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles=
: 0x3c8b5041383, max_idle_ns: 440795392027 ns
[    0.212932] Calibrating delay loop (skipped), value calculated using ti=
mer frequency.. 8400.50 BogoMIPS (lpj=3D42002530)
[    0.212954] x86/cpu: User Mode Instruction Prevention (UMIP) activated
[    0.213207] LVT offset 1 assigned for vector 0xf9
[    0.213208] LVT offset 2 assigned for vector 0xf4
[    0.213401] Last level iTLB entries: 4KB 512, 2MB 512, 4MB 256
[    0.213403] Last level dTLB entries: 4KB 3072, 2MB 3072, 4MB 1536, 1GB =
0
[    0.213406] process: using mwait in idle threads
[    0.213409] mitigations: Enabled attack vectors: user_kernel, user_user=
, guest_host, guest_guest, SMT mitigations: auto
[    0.213413] Speculative Store Bypass: Mitigation: Speculative Store Byp=
ass disabled via prctl
[    0.213415] Transient Scheduler Attacks: Mitigation: Clear CPU buffers
[    0.213416] Spectre V2 : Mitigation: Enhanced / Automatic IBRS
[    0.213417] Spectre V2 : User space: Mitigation: STIBP always-on protec=
tion
[    0.213419] Speculative Return Stack Overflow: Mitigation: Safe RET
[    0.213420] VMSCAPE: Mitigation: IBPB before exit to userspace
[    0.213421] Spectre V1 : Mitigation: usercopy/swapgs barriers and __use=
r pointer sanitization
[    0.213424] Spectre V2 : mitigation: Enabling conditional Indirect Bran=
ch Prediction Barrier
[    0.213426] active return thunk: srso_alias_return_thunk
[    0.213438] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating poin=
t registers'
[    0.213439] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
[    0.213441] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
[    0.213442] x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'
[    0.213443] x86/fpu: Supporting XSAVE feature 0x040: 'AVX-512 Hi256'
[    0.213444] x86/fpu: Supporting XSAVE feature 0x080: 'AVX-512 ZMM_Hi256=
'
[    0.213445] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys U=
ser registers'
[    0.213446] x86/fpu: Supporting XSAVE feature 0x800: 'Control-flow User=
 registers'
[    0.213447] x86/fpu: Supporting XSAVE feature 0x1000: 'Control-flow Ker=
nel registers (KVM only)'
[    0.213449] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
[    0.213451] x86/fpu: xstate_offset[5]:  832, xstate_sizes[5]:   64
[    0.213452] x86/fpu: xstate_offset[6]:  896, xstate_sizes[6]:  512
[    0.213453] x86/fpu: xstate_offset[7]: 1408, xstate_sizes[7]: 1024
[    0.213454] x86/fpu: xstate_offset[9]: 2432, xstate_sizes[9]:    8
[    0.213455] x86/fpu: xstate_offset[11]: 2440, xstate_sizes[11]:   16
[    0.213457] x86/fpu: xstate_offset[12]: 2456, xstate_sizes[12]:   24
[    0.213458] x86/fpu: Enabled xstate features 0x1ae7, context size is 24=
80 bytes, using 'compacted' format.
[    0.242476] pid_max: default: 32768 minimum: 301
[    0.242570] VFS: Disk quotas dquot_6.6.0
[    0.242574] VFS: Dquot-cache hash table entries: 512 (4096 bytes)
[    0.242615] Mount-cache hash table entries: 131072 (order: 8, 1048576 b=
ytes, linear)
[    0.242647] Mountpoint-cache hash table entries: 131072 (order: 8, 1048=
576 bytes, linear)
[    0.242724] VFS: Finished mounting rootfs on nullfs
[    0.363118] smpboot: CPU0: AMD Ryzen 7 8700G w/ Radeon 780M Graphics (f=
amily: 0x19, model: 0x75, stepping: 0x2)
[    0.363364] Performance Events: Fam17h+ 16-deep LBR, core perfctr, AMD =
PMU driver.
[    0.363399] ... version:                   2
[    0.363402] ... bit width:                 48
[    0.363404] ... generic counters:          6
[    0.363406] ... generic bitmap:            000000000000003f
[    0.363409] ... fixed-purpose counters:    0
[    0.363411] ... fixed-purpose bitmap:      0000000000000000
[    0.363414] ... value mask:                0000ffffffffffff
[    0.363416] ... max period:                00007fffffffffff
[    0.363419] ... global_ctrl mask:          000000000000003f
[    0.363552] signal: max sigframe size: 3376
[    0.363581] rcu: Hierarchical SRCU implementation.
[    0.363584] rcu: 	Max phase no-delay instances is 1000.
[    0.363633] Timer migration: 2 hierarchy levels; 8 children per group; =
2 crossnode level
[    0.366664] smp: Bringing up secondary CPUs ...
[    0.366786] smpboot: x86: Booting SMP configuration:
[    0.366789] .... node  #0, CPUs:        #1  #2  #3  #4  #5  #6  #7  #8 =
 #9 #10 #11 #12 #13 #14 #15
[    0.384931] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[    0.394931] smp: Brought up 1 node, 16 CPUs
[    0.394931] smpboot: Total of 16 processors activated (134408.09 BogoMI=
PS)
[    0.394931] Memory: 63199144K/64610720K available (25386K kernel code, =
4191K rwdata, 16232K rodata, 20944K init, 3448K bss, 1398256K reserved, 0K=
 cma-reserved)
[    0.394931] devtmpfs: initialized
[    0.394931] x86/mm: Memory block size: 128MB
[    0.410467] ACPI: PM: Registering ACPI NVS region [mem 0x0a200000-0x0a2=
3bfff] (245760 bytes)
[    0.410467] ACPI: PM: Registering ACPI NVS region [mem 0x95dac000-0x97d=
abfff] (33554432 bytes)
[    0.410467] ACPI: PM: Registering ACPI NVS region [mem 0x988ba000-0x988=
bafff] (4096 bytes)
[    0.410467] ACPI: PM: Registering ACPI NVS region [mem 0x99e84000-0x99e=
85fff] (8192 bytes)
[    0.410467] posixtimers hash table entries: 8192 (order: 5, 131072 byte=
s, linear)
[    0.410467] futex hash table entries: 4096 (262144 bytes on 1 NUMA node=
s, total 256 KiB, linear).
[    0.410467] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.410467] DMA: preallocated 4096 KiB GFP_KERNEL pool for atomic alloc=
ations
[    0.410467] DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA pool for atom=
ic allocations
[    0.410467] DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA32 pool for at=
omic allocations
[    0.410467] audit: initializing netlink subsys (disabled)
[    0.410467] audit: type=3D2000 audit(1796325624.240:1): state=3Dinitial=
ized audit_enabled=3D0 res=3D1
[    0.410467] thermal_sys: Registered thermal governor 'bang_bang'
[    0.410467] thermal_sys: Registered thermal governor 'step_wise'
[    0.410467] thermal_sys: Registered thermal governor 'user_space'
[    0.410467] thermal_sys: Registered thermal governor 'power_allocator'
[    0.410467] cpuidle: using governor ladder
[    0.410467] cpuidle: using governor menu
[    0.420145] efi: Freeing EFI boot services memory: 130220K
[    0.420150] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
[    0.420237] PCI: ECAM [mem 0xe0000000-0xefffffff] (base 0xe0000000) for=
 domain 0000 [bus 00-ff]
[    0.420254] PCI: Using configuration type 1 for base access
[    0.420356] ACPI: Added _OSI(Module Device)
[    0.420356] ACPI: Added _OSI(Processor Device)
[    0.420356] ACPI: Added _OSI(Processor Aggregator Device)
[    0.458678] ACPI: 18 ACPI AML tables successfully acquired and loaded
[    0.645819] ACPI: \_SB_: platform _OSC: OS support mask [006e7eff]
[    0.645974] ACPI: \_SB_: platform _OSC: OS control mask [006e7eff]
[    0.649231] ACPI: USB4 _OSC: OS supports USB3+ DisplayPort+ PCIe+ XDoma=
in+
[    0.649235] ACPI: USB4 _OSC: OS controls USB3+ DisplayPort+ PCIe+ XDoma=
in+
[    0.654227] ACPI: Interpreter enabled
[    0.654399] ACPI: PM: (supports S0 S3 S4 S5)
[    0.654402] ACPI: Using IOAPIC for interrupt routing
[    0.876640] PCI: Using host bridge windows from ACPI; if necessary, use=
 "pci=3Dnocrs" and report a bug
[    0.876645] PCI: Ignoring E820 reservations for host bridge windows
[    0.877452] ACPI: Enabled 10 GPEs in block 00 to 1F
[    0.880948] ACPI: \_SB_.PCI0.GP11.PWRS: New power resource
[    0.882033] ACPI: \_SB_.PCI0.GP11.SWUS.PWRS: New power resource
[    0.883272] ACPI: \_SB_.PCI0.GP12.PWRS: New power resource
[    0.884343] ACPI: \_SB_.PCI0.GP12.SWUS.PWRS: New power resource
[    0.886180] ACPI: \_SB_.PCI0.GP17.XHC0.P0U0: New power resource
[    0.888612] ACPI: \_SB_.PCI0.GP17.XHC1.P0U1: New power resource
[    0.891846] ACPI: \_SB_.PCI0.GP19.XHC3.PWRS: New power resource
[    0.893921] ACPI: \_SB_.PCI0.GP19.XHC4.PWRS: New power resource
[    0.895994] ACPI: \_SB_.PCI0.GP19.NHI0.PWRS: New power resource
[    0.897096] ACPI: \_SB_.PCI0.GP19.NHI1.PWRS: New power resource
[    0.897728] ACPI: \_SB_.PCI0.GPP1.P0NV: New power resource
[    0.898196] ACPI: \_SB_.PCI0.GPP5.PWRS: New power resource
[    0.898714] ACPI: \_SB_.PCI0.GPP5.UP00.PWRS: New power resource
[    0.899184] ACPI: \_SB_.PCI0.GPP5.UP00.DP00.PWRS: New power resource
[    0.900260] ACPI: \_SB_.PCI0.GPP5.UP00.DP08.PWRS: New power resource
[    0.900653] ACPI: \_SB_.PCI0.GPP5.UP00.DP08.EP00.PWRS: New power resour=
ce
[    0.901089] ACPI: \_SB_.PCI0.GPP5.UP00.DP10.PWRS: New power resource
[    0.901555] ACPI: \_SB_.PCI0.GPP5.UP00.DP10.WN00.PWRS: New power resour=
ce
[    0.902027] ACPI: \_SB_.PCI0.GPP5.UP00.DP18.PWRS: New power resource
[    0.902495] ACPI: \_SB_.PCI0.GPP5.UP00.DP18.LN00.PWRS: New power resour=
ce
[    0.903145] ACPI: \_SB_.PCI0.GPP5.UP00.DP20.PWRS: New power resource
[    0.904222] ACPI: \_SB_.PCI0.GPP5.UP00.DP28.PWRS: New power resource
[    0.905002] ACPI: \_SB_.PCI0.GPP5.UP00.DP28.EP00.PWRS: New power resour=
ce
[    0.905476] ACPI: \_SB_.PCI0.GPP5.UP00.DP30.PWRS: New power resource
[    0.906261] ACPI: \_SB_.PCI0.GPP5.UP00.DP30.EP00.PWRS: New power resour=
ce
[    0.906735] ACPI: \_SB_.PCI0.GPP5.UP00.DP38.PWRS: New power resource
[    0.907512] ACPI: \_SB_.PCI0.GPP5.UP00.DP38.EP00.PWRS: New power resour=
ce
[    0.907990] ACPI: \_SB_.PCI0.GPP5.UP00.DP40.PWRS: New power resource
[    0.908768] ACPI: \_SB_.PCI0.GPP5.UP00.DP40.EP00.PWRS: New power resour=
ce
[    0.909244] ACPI: \_SB_.PCI0.GPP5.UP00.DP48.PWRS: New power resource
[    0.909638] ACPI: \_SB_.PCI0.GPP5.UP00.DP48.EP00.PWRS: New power resour=
ce
[    0.910070] ACPI: \_SB_.PCI0.GPP5.UP00.DP50.PWRS: New power resource
[    0.910462] ACPI: \_SB_.PCI0.GPP5.UP00.DP50.EP00.PWRS: New power resour=
ce
[    0.910893] ACPI: \_SB_.PCI0.GPP5.UP00.DP58.PWRS: New power resource
[    0.911284] ACPI: \_SB_.PCI0.GPP5.UP00.DP58.EP00.PWRS: New power resour=
ce
[    0.911721] ACPI: \_SB_.PCI0.GPP5.UP00.DP60.PWRS: New power resource
[    0.912186] ACPI: \_SB_.PCI0.GPP5.UP00.DP60.XH00.PWRS: New power resour=
ce
[    0.920513] ACPI: \_SB_.PCI0.GPP5.UP00.DP68.PWRS: New power resource
[    0.920974] ACPI: \_SB_.PCI0.GPP5.UP00.DP68.SA00.PWRS: New power resour=
ce
[    0.922571] ACPI: \_SB_.PCI0.GPP6.PWRS: New power resource
[    0.924078] ACPI: \_SB_.PCI0.GPP6.U4UP.PWRS: New power resource
[    0.925044] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P0.PWRS: New power resource
[    0.925922] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P0.UP0D.PWRS: New power resour=
ce
[    0.927364] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P1.PWRS: New power resource
[    0.928494] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P1.UP1D.PWRS: New power resour=
ce
[    0.929435] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P2.PWRS: New power resource
[    0.930307] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P2.UXHC.PWRS: New power resour=
ce
[    0.933309] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P3.PWRS: New power resource
[    0.934194] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P3.UHI0.PWRS: New power resour=
ce
[    0.942850] ACPI: \_SB_.PRWL: New power resource
[    0.942889] ACPI: \_SB_.PRWB: New power resource
[    0.944677] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
[    0.944684] acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM Clo=
ckPM Segments MSI EDR HPX-Type3]
[    0.944928] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug SHPCHot=
plug PME AER PCIeCapability LTR DPC]
[    0.946014] PCI host bridge to bus 0000:00
[    0.946020] pci_bus 0000:00: root bus resource [io  0x0000-0x03af windo=
w]
[    0.946025] pci_bus 0000:00: root bus resource [io  0x03e0-0x0cf7 windo=
w]
[    0.946028] pci_bus 0000:00: root bus resource [io  0x03b0-0x03df windo=
w]
[    0.946032] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff windo=
w]
[    0.946036] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000dff=
ff window]
[    0.946039] pci_bus 0000:00: root bus resource [mem 0xf2000000-0xf6ffff=
ff window]
[    0.946043] pci_bus 0000:00: root bus resource [mem 0xf0000000-0xf1ffff=
ff window]
[    0.946047] pci_bus 0000:00: root bus resource [mem 0xa0000000-0xdfffff=
ff window]
[    0.946051] pci_bus 0000:00: root bus resource [mem 0x1060000000-0xfcff=
ffffff window]
[    0.946055] pci_bus 0000:00: root bus resource [bus 00-ff]
[    0.946058] acpi PNP0A08:00: OS native features: SHPCHotplug+ PCIeHotpl=
ug+ PME+ AER+ DPC+ LTR+
[    0.969528] pci 0000:00:00.0: [1022:14e8] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.969727] pci 0000:00:00.2: [1022:14e9] type 00 class 0x080600 conven=
tional PCI endpoint
[    0.969881] pci 0000:00:01.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.970031] pci 0000:00:01.2: [1022:14ed] type 01 class 0x060400 PCIe R=
oot Port
[    0.970051] pci 0000:00:01.2: PCI bridge to [bus 01]
[    0.970060] pci 0000:00:01.2:   bridge window [mem 0xddb00000-0xddbffff=
f]
[    0.970152] pci 0000:00:01.2: PME# supported from D0 D3hot D3cold
[    0.970364] pci 0000:00:02.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.970510] pci 0000:00:02.1: [1022:14ee] type 01 class 0x060400 PCIe R=
oot Port
[    0.970532] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    0.970539] pci 0000:00:02.1:   bridge window [io  0xf000-0xffff]
[    0.970544] pci 0000:00:02.1:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    0.970646] pci 0000:00:02.1: PME# supported from D0 D3hot D3cold
[    0.972994] pci 0000:00:02.2: [1022:14ee] type 01 class 0x060400 PCIe R=
oot Port
[    0.973014] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    0.973020] pci 0000:00:02.2:   bridge window [io  0x8000-0xdfff]
[    0.973025] pci 0000:00:02.2:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    0.973034] pci 0000:00:02.2:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    0.973116] pci 0000:00:02.2: PME# supported from D0 D3hot D3cold
[    0.997694] pci 0000:00:03.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.997954] pci 0000:00:04.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.998101] pci 0000:00:08.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.998239] pci 0000:00:08.1: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    0.998259] pci 0000:00:08.1: PCI bridge to [bus 72]
[    0.998265] pci 0000:00:08.1:   bridge window [io  0xe000-0xefff]
[    0.998270] pci 0000:00:08.1:   bridge window [mem 0xdd200000-0xdd7ffff=
f]
[    0.998279] pci 0000:00:08.1:   bridge window [mem 0xf800000000-0xf80ff=
fffff 64bit pref]
[    0.998290] pci 0000:00:08.1: enabling Extended Tags
[    0.998342] pci 0000:00:08.1: PME# supported from D0 D3hot D3cold
[    0.999473] pci 0000:00:08.2: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    0.999506] pci 0000:00:08.2: PCI bridge to [bus 73]
[    0.999513] pci 0000:00:08.2:   bridge window [mem 0xdda00000-0xddaffff=
f]
[    0.999521] pci 0000:00:08.2:   bridge window [mem 0xf810000000-0xf8100=
fffff 64bit pref]
[    0.999530] pci 0000:00:08.2: enabling Extended Tags
[    0.999571] pci 0000:00:08.2: PME# supported from D0 D3hot D3cold
[    0.999721] pci 0000:00:08.3: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    0.999737] pci 0000:00:08.3: PCI bridge to [bus 74]
[    0.999744] pci 0000:00:08.3:   bridge window [mem 0xdd800000-0xdd9ffff=
f]
[    0.999757] pci 0000:00:08.3: enabling Extended Tags
[    0.999798] pci 0000:00:08.3: PME# supported from D0 D3hot D3cold
[    0.999982] pci 0000:00:14.0: [1022:790b] type 00 class 0x0c0500 conven=
tional PCI endpoint
[    1.000151] pci 0000:00:14.3: [1022:790e] type 00 class 0x060100 conven=
tional PCI endpoint
[    1.000323] pci 0000:00:18.0: [1022:14f0] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000377] pci 0000:00:18.1: [1022:14f1] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000429] pci 0000:00:18.2: [1022:14f2] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000482] pci 0000:00:18.3: [1022:14f3] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000533] pci 0000:00:18.4: [1022:14f4] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000587] pci 0000:00:18.5: [1022:14f5] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000639] pci 0000:00:18.6: [1022:14f6] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000690] pci 0000:00:18.7: [1022:14f7] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.000851] pci 0000:01:00.0: [144d:a80a] type 00 class 0x010802 PCIe E=
ndpoint
[    1.000887] pci 0000:01:00.0: BAR 0 [mem 0xddb00000-0xddb03fff 64bit]
[    1.001174] pci 0000:00:01.2: PCI bridge to [bus 01]
[    1.001309] pci 0000:02:00.0: [1022:43f4] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.001337] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.001344] pci 0000:02:00.0:   bridge window [io  0xf000-0xffff]
[    1.001349] pci 0000:02:00.0:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.001372] pci 0000:02:00.0: enabling Extended Tags
[    1.001443] pci 0000:02:00.0: PME# supported from D0 D3hot D3cold
[    1.004272] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    1.004511] pci 0000:03:00.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.004539] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.004569] pci 0000:03:00.0: enabling Extended Tags
[    1.004647] pci 0000:03:00.0: PME# supported from D0 D3hot D3cold
[    1.004897] pci 0000:03:02.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.004925] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.004932] pci 0000:03:02.0:   bridge window [io  0xf000-0xffff]
[    1.004938] pci 0000:03:02.0:   bridge window [mem 0xdd000000-0xdd0ffff=
f]
[    1.004962] pci 0000:03:02.0: enabling Extended Tags
[    1.005036] pci 0000:03:02.0: PME# supported from D0 D3hot D3cold
[    1.006983] pci 0000:03:03.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.007011] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.007021] pci 0000:03:03.0:   bridge window [mem 0xdca00000-0xdccffff=
f]
[    1.007045] pci 0000:03:03.0: enabling Extended Tags
[    1.007120] pci 0000:03:03.0: PME# supported from D0 D3hot D3cold
[    1.009062] pci 0000:03:04.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.009090] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.009120] pci 0000:03:04.0: enabling Extended Tags
[    1.009197] pci 0000:03:04.0: PME# supported from D0 D3hot D3cold
[    1.009447] pci 0000:03:05.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.009474] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.009504] pci 0000:03:05.0: enabling Extended Tags
[    1.009582] pci 0000:03:05.0: PME# supported from D0 D3hot D3cold
[    1.009830] pci 0000:03:06.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.009857] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.009887] pci 0000:03:06.0: enabling Extended Tags
[    1.009964] pci 0000:03:06.0: PME# supported from D0 D3hot D3cold
[    1.010216] pci 0000:03:07.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.010243] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.010273] pci 0000:03:07.0: enabling Extended Tags
[    1.010350] pci 0000:03:07.0: PME# supported from D0 D3hot D3cold
[    1.010602] pci 0000:03:08.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.010629] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.010659] pci 0000:03:08.0: enabling Extended Tags
[    1.010736] pci 0000:03:08.0: PME# supported from D0 D3hot D3cold
[    1.010989] pci 0000:03:0c.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.011016] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.011023] pci 0000:03:0c.0:   bridge window [mem 0xdcf00000-0xdcfffff=
f]
[    1.011046] pci 0000:03:0c.0: enabling Extended Tags
[    1.011098] pci 0000:03:0c.0: PME# supported from D0 D3hot D3cold
[    1.013029] pci 0000:03:0d.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.013057] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.013065] pci 0000:03:0d.0:   bridge window [mem 0xdce00000-0xdceffff=
f]
[    1.013088] pci 0000:03:0d.0: enabling Extended Tags
[    1.013140] pci 0000:03:0d.0: PME# supported from D0 D3hot D3cold
[    1.014935] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.015013] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.015147] pci 0000:05:00.0: [10ec:8125] type 00 class 0x020000 PCIe E=
ndpoint
[    1.015217] pci 0000:05:00.0: BAR 0 [io  0xf000-0xf0ff]
[    1.015226] pci 0000:05:00.0: BAR 2 [mem 0xdd000000-0xdd00ffff 64bit]
[    1.015233] pci 0000:05:00.0: BAR 4 [mem 0xdd010000-0xdd013fff 64bit]
[    1.015389] pci 0000:05:00.0: supports D1 D2
[    1.015392] pci 0000:05:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.032994] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.033170] pci 0000:06:00.0: [14c3:7925] type 00 class 0x028000 PCIe E=
ndpoint
[    1.033260] pci 0000:06:00.0: BAR 0 [mem 0xdca00000-0xdcbfffff 64bit]
[    1.033270] pci 0000:06:00.0: BAR 2 [mem 0xdcc00000-0xdcc07fff 64bit]
[    1.033422] pci 0000:06:00.0: PME# supported from D0 D3hot D3cold
[    1.053011] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.053132] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.053245] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.053360] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.053472] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.053583] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.053723] pci 0000:0c:00.0: [1022:43fc] type 00 class 0x0c0330 PCIe L=
egacy Endpoint
[    1.053776] pci 0000:0c:00.0: BAR 0 [mem 0xdcf00000-0xdcf07fff 64bit]
[    1.053795] pci 0000:0c:00.0: enabling Extended Tags
[    1.053876] pci 0000:0c:00.0: PME# supported from D0 D3hot D3cold
[    1.055559] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.055675] pci 0000:0d:00.0: [1022:43f6] type 00 class 0x010601 PCIe L=
egacy Endpoint
[    1.055725] pci 0000:0d:00.0: BAR 5 [mem 0xdce80000-0xdce803ff]
[    1.055729] pci 0000:0d:00.0: ROM [mem 0xdce00000-0xdce7ffff pref]
[    1.055739] pci 0000:0d:00.0: enabling Extended Tags
[    1.055796] pci 0000:0d:00.0: PME# supported from D0 D3hot D3cold
[    1.057048] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.057273] pci 0000:0e:00.0: [1b21:2421] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.057300] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.057308] pci 0000:0e:00.0:   bridge window [io  0x8000-0xdfff]
[    1.057313] pci 0000:0e:00.0:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.057325] pci 0000:0e:00.0:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.057412] pci 0000:0e:00.0: PME# supported from D0 D3hot D3cold
[    1.122280] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    1.122576] pci 0000:0f:00.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.122604] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.122612] pci 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[    1.122617] pci 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[    1.122629] pci 0000:0f:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[    1.122836] pci 0000:0f:00.0: PME# supported from D0 D3hot D3cold
[    1.144981] pci 0000:0f:01.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.145014] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.145022] pci 0000:0f:01.0:   bridge window [io  0x8000-0xafff]
[    1.145028] pci 0000:0f:01.0:   bridge window [mem 0xac000000-0xc3fffff=
f]
[    1.145041] pci 0000:0f:01.0:   bridge window [mem 0xb800000000-0xd7fff=
fffff 64bit pref]
[    1.145263] pci 0000:0f:01.0: PME# supported from D0 D3hot D3cold
[    1.157320] pci 0000:0f:02.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.157352] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.157361] pci 0000:0f:02.0:   bridge window [mem 0xdc400000-0xdc7ffff=
f]
[    1.157456] pci 0000:0f:02.0: PME# supported from D0 D3hot D3cold
[    1.181988] pci 0000:0f:03.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.182016] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.182024] pci 0000:0f:03.0:   bridge window [mem 0xdc000000-0xdc3ffff=
f]
[    1.182108] pci 0000:0f:03.0: PME# supported from D0 D3hot D3cold
[    1.206794] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.207066] pci 0000:10:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.207120] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.207368] pci 0000:10:00.0: supports D1 D2
[    1.207371] pci 0000:10:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.218483] pci 0000:10:00.0: 2.000 Gb/s available PCIe bandwidth, limi=
ted by 2.5 GT/s PCIe x1 link at 0000:0f:00.0 (capable of 8.000 Gb/s with 2=
.5 GT/s PCIe x4 link)
[    1.218668] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.218862] pci 0000:11:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.218916] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.219175] pci 0000:11:00.0: supports D1 D2
[    1.219177] pci 0000:11:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.219652] pci 0000:11:01.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.219705] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.219964] pci 0000:11:01.0: supports D1 D2
[    1.219966] pci 0000:11:01.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.220457] pci 0000:11:02.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.220515] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.220791] pci 0000:11:02.0: supports D1 D2
[    1.220794] pci 0000:11:02.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.221300] pci 0000:11:03.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.221358] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.221642] pci 0000:11:03.0: supports D1 D2
[    1.221644] pci 0000:11:03.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.222117] pci 0000:11:04.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.222171] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.222435] pci 0000:11:04.0: supports D1 D2
[    1.222438] pci 0000:11:04.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.222860] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.223126] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.223225] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.223322] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.223419] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.223543] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.223811] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.223916] pci 0000:70:00.0: [1b21:2426] type 00 class 0x0c0330 PCIe L=
egacy Endpoint
[    1.223956] pci 0000:70:00.0: BAR 0 [mem 0xdc400000-0xdc407fff 64bit]
[    1.224030] pci 0000:70:00.0: PME# supported from D0 D3hot D3cold
[    1.234989] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.235216] pci 0000:71:00.0: [1b21:2425] type 00 class 0x0c0340 PCIe L=
egacy Endpoint
[    1.235254] pci 0000:71:00.0: BAR 0 [mem 0xdc000000-0xdc03ffff 64bit]
[    1.235260] pci 0000:71:00.0: BAR 2 [mem 0xdc040000-0xdc04ffff 64bit]
[    1.235344] pci 0000:71:00.0: PME# supported from D0 D3hot D3cold
[    1.246847] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.247017] pci 0000:72:00.0: [1002:15bf] type 00 class 0x030000 PCIe L=
egacy Endpoint
[    1.247047] pci 0000:72:00.0: BAR 0 [mem 0xf800000000-0xf80fffffff 64bi=
t pref]
[    1.247052] pci 0000:72:00.0: BAR 2 [mem 0xdd200000-0xdd3fffff 64bit pr=
ef]
[    1.247057] pci 0000:72:00.0: BAR 4 [io  0xe000-0xe0ff]
[    1.247061] pci 0000:72:00.0: BAR 5 [mem 0xdd700000-0xdd77ffff]
[    1.247069] pci 0000:72:00.0: enabling Extended Tags
[    1.247135] pci 0000:72:00.0: PME# supported from D1 D2 D3hot D3cold
[    1.247337] pci 0000:72:00.1: [1002:1640] type 00 class 0x040300 PCIe L=
egacy Endpoint
[    1.247365] pci 0000:72:00.1: BAR 0 [mem 0xdd788000-0xdd78bfff]
[    1.247376] pci 0000:72:00.1: enabling Extended Tags
[    1.247419] pci 0000:72:00.1: PME# supported from D1 D2 D3hot D3cold
[    1.247561] pci 0000:72:00.2: [1022:15c7] type 00 class 0x108000 PCIe E=
ndpoint
[    1.247590] pci 0000:72:00.2: BAR 2 [mem 0xdd600000-0xdd6fffff]
[    1.247595] pci 0000:72:00.2: BAR 5 [mem 0xdd78c000-0xdd78dfff]
[    1.247603] pci 0000:72:00.2: enabling Extended Tags
[    1.247734] pci 0000:72:00.3: [1022:15b9] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.247763] pci 0000:72:00.3: BAR 0 [mem 0xdd500000-0xdd5fffff 64bit]
[    1.247774] pci 0000:72:00.3: enabling Extended Tags
[    1.247818] pci 0000:72:00.3: PME# supported from D0 D3hot D3cold
[    1.247993] pci 0000:72:00.4: [1022:15ba] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.248028] pci 0000:72:00.4: BAR 0 [mem 0xdd400000-0xdd4fffff 64bit]
[    1.248045] pci 0000:72:00.4: enabling Extended Tags
[    1.248098] pci 0000:72:00.4: PME# supported from D0 D3hot D3cold
[    1.248259] pci 0000:72:00.6: [1022:15e3] type 00 class 0x040300 PCIe E=
ndpoint
[    1.248292] pci 0000:72:00.6: BAR 0 [mem 0xdd780000-0xdd787fff]
[    1.248304] pci 0000:72:00.6: enabling Extended Tags
[    1.248354] pci 0000:72:00.6: PME# supported from D0 D3hot D3cold
[    1.248547] pci 0000:00:08.1: PCI bridge to [bus 72]
[    1.248627] pci 0000:73:00.0: [1022:14ec] type 00 class 0x130000 PCIe E=
ndpoint
[    1.248669] pci 0000:73:00.0: enabling Extended Tags
[    1.248733] pci 0000:73:00.0: PME# supported from D3hot D3cold
[    1.248879] pci 0000:73:00.1: [1022:1502] type 00 class 0x118000 PCIe E=
ndpoint
[    1.248920] pci 0000:73:00.1: BAR 0 [mem 0xdda00000-0xdda7ffff]
[    1.248924] pci 0000:73:00.1: BAR 1 [mem 0xddac0000-0xddac1fff]
[    1.248929] pci 0000:73:00.1: BAR 2 [mem 0xf810000000-0xf81003ffff 64bi=
t pref]
[    1.248934] pci 0000:73:00.1: BAR 4 [mem 0xdda80000-0xddabffff]
[    1.248943] pci 0000:73:00.1: enabling Extended Tags
[    1.249152] pci 0000:00:08.2: PCI bridge to [bus 73]
[    1.249269] pci 0000:74:00.0: [1022:14ec] type 00 class 0x130000 PCIe E=
ndpoint
[    1.249304] pci 0000:74:00.0: enabling Extended Tags
[    1.249462] pci 0000:74:00.3: [1022:15c0] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.249491] pci 0000:74:00.3: BAR 0 [mem 0xdd900000-0xdd9fffff 64bit]
[    1.249502] pci 0000:74:00.3: enabling Extended Tags
[    1.249546] pci 0000:74:00.3: PME# supported from D0 D3hot D3cold
[    1.249705] pci 0000:74:00.4: [1022:15c1] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.249734] pci 0000:74:00.4: BAR 0 [mem 0xdd800000-0xdd8fffff 64bit]
[    1.249745] pci 0000:74:00.4: enabling Extended Tags
[    1.249789] pci 0000:74:00.4: PME# supported from D0 D3hot D3cold
[    1.249951] pci 0000:00:08.3: PCI bridge to [bus 74]
[    1.250102] pci_bus 0000:00: on NUMA node 0
[    1.259450] pci 0000:03:00.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.261399] pci 0000:03:04.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.261904] pci 0000:03:05.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.262479] pci 0000:03:06.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.263184] pci 0000:03:07.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.263760] pci 0000:03:08.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.271885] ACPI: PCI: Interrupt link LNKA configured for IRQ 0
[    1.271974] ACPI: PCI: Interrupt link LNKB configured for IRQ 0
[    1.272056] ACPI: PCI: Interrupt link LNKC configured for IRQ 0
[    1.272151] ACPI: PCI: Interrupt link LNKD configured for IRQ 0
[    1.272240] ACPI: PCI: Interrupt link LNKE configured for IRQ 0
[    1.272316] ACPI: PCI: Interrupt link LNKF configured for IRQ 0
[    1.272392] ACPI: PCI: Interrupt link LNKG configured for IRQ 0
[    1.272468] ACPI: PCI: Interrupt link LNKH configured for IRQ 0
[    1.274790] iommu: Default domain type: Passthrough
[    1.274790] SCSI subsystem initialized
[    1.274790] libata version 3.00 loaded.
[    1.274790] ACPI: bus type USB registered
[    1.274790] usbcore: registered new interface driver usbfs
[    1.274790] usbcore: registered new interface driver hub
[    1.274790] usbcore: registered new device driver usb
[    1.320042] efivars: Registered efivars operations
[    1.320042] Advanced Linux Sound Architecture Driver Initialized.
[    1.320042] PCI: Using ACPI for IRQ routing
[    1.329594] PCI: pci_cache_line_size set to 64 bytes
[    1.329716] e820: register RAM buffer resource [mem 0x099ff000-0x0bffff=
ff]
[    1.329721] e820: register RAM buffer resource [mem 0x0a200000-0x0bffff=
ff]
[    1.329724] e820: register RAM buffer resource [mem 0x0b000000-0x0bffff=
ff]
[    1.329727] e820: register RAM buffer resource [mem 0x82861000-0x83ffff=
ff]
[    1.329731] e820: register RAM buffer resource [mem 0x85a03000-0x87ffff=
ff]
[    1.329734] e820: register RAM buffer resource [mem 0x87c2c000-0x87ffff=
ff]
[    1.329737] e820: register RAM buffer resource [mem 0x988ba000-0x9bffff=
ff]
[    1.329741] e820: register RAM buffer resource [mem 0x99e84000-0x9bffff=
ff]
[    1.329744] e820: register RAM buffer resource [mem 0x99ffa000-0x9bffff=
ff]
[    1.329747] e820: register RAM buffer resource [mem 0x9a000000-0x9bffff=
ff]
[    1.329750] e820: register RAM buffer resource [mem 0xfde300000-0xfdfff=
ffff]
[    1.329770] pci 0000:72:00.0: vgaarb: setting as boot VGA device
[    1.329770] pci 0000:72:00.0: vgaarb: bridge control possible
[    1.329770] pci 0000:72:00.0: vgaarb: VGA device added: decodes=3Dio+me=
m,owns=3Dnone,locks=3Dnone
[    1.329770] vgaarb: loaded
[    1.329770] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
[    1.329770] hpet0: 3 comparators, 32-bit 14.318180 MHz counter
[    1.329770] clocksource: Switched to clocksource tsc-early
[    1.329770] acpi PNP0C01:00: Reserved [mem 0xe0000000-0xefffffff]
[    1.329770] acpi PNP0C02:00: Could not reserve [mem 0xf7500000-0xf757ff=
ff]
[    1.329770] acpi PNP0C02:01: Reserved [mem 0xfe0000000-0x105fffffff]
[    1.329770] acpi PNP0C02:02: Reserved [io  0x0a00-0x0a2f]
[    1.329770] acpi PNP0C02:02: Reserved [io  0x0a30-0x0a3f]
[    1.329770] acpi PNP0C02:02: Reserved [io  0x0a40-0x0a4f]
[    1.329770] acpi PNP0C02:02: Reserved [mem 0xfe100000-0xfe11ffff]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0010-0x001f]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0022-0x003f]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0063]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0065]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0067-0x006f]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0072-0x007f]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0080]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0084-0x0086]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0088]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x008c-0x008e]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x0090-0x009f]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x00a2-0x00bf]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x00b1]
[    1.329770] acpi PNP0C02:03: Skipped [io  0x00e0-0x00ef]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x04d0-0x04d1]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x040b]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x04d6]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0c00-0x0c01]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0c14]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0c50-0x0c51]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0c52]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0c6c]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0c6f]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0cd8-0x0cdf]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0800-0x089f]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0b00-0x0b0f]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0b20-0x0b3f]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0900-0x090f]
[    1.329770] acpi PNP0C02:03: Reserved [io  0x0910-0x091f]
[    1.329770] acpi PNP0C02:03: Reserved [mem 0xfedc0000-0xfedc0fff]
[    1.329770] acpi PNP0C02:03: Reserved [mem 0xfee00000-0xfee00fff]
[    1.329770] acpi PNP0C02:03: Reserved [mem 0xfec10000-0xfec10fff]
[    1.329770] acpi PNP0C02:03: Reserved [mem 0xfeb00000-0xfeb00fff]
[    1.329770] acpi PNP0C02:03: Reserved [mem 0xff000000-0xffffffff]
[    1.329770] pnp: PnP ACPI init
[    1.337977] pnp: PnP ACPI: found 0 devices
[    1.342649] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, =
max_idle_ns: 2085701024 ns
[    1.342754] NET: Registered PF_INET protocol family
[    1.342925] IP idents hash table entries: 262144 (order: 9, 2097152 byt=
es, linear)
[    1.345030] tcp_listen_portaddr_hash hash table entries: 32768 (order: =
7, 524288 bytes, linear)
[    1.345055] Table-perturb hash table entries: 65536 (order: 6, 262144 b=
ytes, linear)
[    1.345062] TCP established hash table entries: 524288 (order: 10, 4194=
304 bytes, linear)
[    1.345284] TCP bind hash table entries: 65536 (order: 9, 2097152 bytes=
, linear)
[    1.345358] TCP: Hash tables configured (established 524288 bind 65536)
[    1.345386] UDP hash table entries: 32768 (order: 9, 2097152 bytes, lin=
ear)
[    1.345504] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    1.345600] RPC: Registered named UNIX socket transport module.
[    1.345603] RPC: Registered udp transport module.
[    1.345606] RPC: Registered tcp transport module.
[    1.345608] RPC: Registered tcp-with-tls transport module.
[    1.345611] RPC: Registered tcp NFSv4.1 backchannel transport module.
[    1.345867] pci 0000:11:01.0: bridge window [io  0x1000-0x0fff] to [bus=
 13] add_size 1000
[    1.345872] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 13] add_size 200000 add_align 100000
[    1.345878] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 13] add_size 200000 add_align 100000
[    1.345883] pci 0000:11:02.0: bridge window [io  0x1000-0x0fff] to [bus=
 14] add_size 1000
[    1.345888] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 14] add_size 200000 add_align 100000
[    1.345893] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 14] add_size 200000 add_align 100000
[    1.345898] pci 0000:11:03.0: bridge window [io  0x1000-0x0fff] to [bus=
 15] add_size 1000
[    1.345902] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 15] add_size 200000 add_align 100000
[    1.345908] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 15] add_size 200000 add_align 100000
[    1.345913] pci 0000:10:00.0: bridge window [io  0x1000-0x0fff] to [bus=
 11-16] add_size 3000
[    1.345920] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 11-16] add_size 600000 add_align 100000
[    1.345928] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 11-16] add_size 600000 add_align 100000
[    1.345940] pci 0000:00:01.2: PCI bridge to [bus 01]
[    1.345949] pci 0000:00:01.2:   bridge window [mem 0xddb00000-0xddbffff=
f]
[    1.345978] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.345995] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.345999] pci 0000:03:02.0:   bridge window [io  0xf000-0xffff]
[    1.346005] pci 0000:03:02.0:   bridge window [mem 0xdd000000-0xdd0ffff=
f]
[    1.346014] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.346020] pci 0000:03:03.0:   bridge window [mem 0xdca00000-0xdccffff=
f]
[    1.346029] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.346040] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.346051] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.346062] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.346073] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.346085] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.346090] pci 0000:03:0c.0:   bridge window [mem 0xdcf00000-0xdcfffff=
f]
[    1.346100] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.346105] pci 0000:03:0d.0:   bridge window [mem 0xdce00000-0xdceffff=
f]
[    1.346114] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.346118] pci 0000:02:00.0:   bridge window [io  0xf000-0xffff]
[    1.346124] pci 0000:02:00.0:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.346133] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    1.346137] pci 0000:00:02.1:   bridge window [io  0xf000-0xffff]
[    1.346142] pci 0000:00:02.1:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.346172] pci 0000:10:00.0: bridge window [mem 0xc4000000-0xc45fffff]=
: assigned
[    1.346176] pci 0000:10:00.0: bridge window [mem 0xd800000000-0xd8005ff=
fff 64bit pref]: assigned
[    1.346181] pci 0000:10:00.0: bridge window [io  0xb000-0xdfff]: assign=
ed
[    1.346189] pci 0000:11:01.0: bridge window [mem 0xc4000000-0xc41fffff]=
: assigned
[    1.346193] pci 0000:11:01.0: bridge window [mem 0xd800000000-0xd8001ff=
fff 64bit pref]: assigned
[    1.346197] pci 0000:11:02.0: bridge window [mem 0xc4200000-0xc43fffff]=
: assigned
[    1.346201] pci 0000:11:02.0: bridge window [mem 0xd800200000-0xd8003ff=
fff 64bit pref]: assigned
[    1.346206] pci 0000:11:03.0: bridge window [mem 0xc4400000-0xc45fffff]=
: assigned
[    1.346210] pci 0000:11:03.0: bridge window [mem 0xd800400000-0xd8005ff=
fff 64bit pref]: assigned
[    1.346214] pci 0000:11:01.0: bridge window [io  0xb000-0xbfff]: assign=
ed
[    1.346218] pci 0000:11:02.0: bridge window [io  0xc000-0xcfff]: assign=
ed
[    1.346222] pci 0000:11:03.0: bridge window [io  0xd000-0xdfff]: assign=
ed
[    1.346227] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.346258] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.346262] pci 0000:11:01.0:   bridge window [io  0xb000-0xbfff]
[    1.346272] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xc41ffff=
f]
[    1.346279] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xd8001=
fffff 64bit pref]
[    1.346291] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.346296] pci 0000:11:02.0:   bridge window [io  0xc000-0xcfff]
[    1.346305] pci 0000:11:02.0:   bridge window [mem 0xc4200000-0xc43ffff=
f]
[    1.346312] pci 0000:11:02.0:   bridge window [mem 0xd800200000-0xd8003=
fffff 64bit pref]
[    1.346324] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.346329] pci 0000:11:03.0:   bridge window [io  0xd000-0xdfff]
[    1.346338] pci 0000:11:03.0:   bridge window [mem 0xc4400000-0xc45ffff=
f]
[    1.346346] pci 0000:11:03.0:   bridge window [mem 0xd800400000-0xd8005=
fffff 64bit pref]
[    1.346358] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.346378] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.346383] pci 0000:10:00.0:   bridge window [io  0xb000-0xdfff]
[    1.346393] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xc45ffff=
f]
[    1.346400] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xd8005=
fffff 64bit pref]
[    1.346412] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.346416] pci 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[    1.346422] pci 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[    1.346427] pci 0000:0f:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[    1.346434] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.346438] pci 0000:0f:01.0:   bridge window [io  0x8000-0xafff]
[    1.346444] pci 0000:0f:01.0:   bridge window [mem 0xac000000-0xc3fffff=
f]
[    1.346450] pci 0000:0f:01.0:   bridge window [mem 0xb800000000-0xd7fff=
fffff 64bit pref]
[    1.346458] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.346463] pci 0000:0f:02.0:   bridge window [mem 0xdc400000-0xdc7ffff=
f]
[    1.346472] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.346478] pci 0000:0f:03.0:   bridge window [mem 0xdc000000-0xdc3ffff=
f]
[    1.346487] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.346491] pci 0000:0e:00.0:   bridge window [io  0x8000-0xdfff]
[    1.346497] pci 0000:0e:00.0:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.346502] pci 0000:0e:00.0:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.346510] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    1.346513] pci 0000:00:02.2:   bridge window [io  0x8000-0xdfff]
[    1.346518] pci 0000:00:02.2:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.346523] pci 0000:00:02.2:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.346550] pci 0000:00:08.1: PCI bridge to [bus 72]
[    1.346553] pci 0000:00:08.1:   bridge window [io  0xe000-0xefff]
[    1.346559] pci 0000:00:08.1:   bridge window [mem 0xdd200000-0xdd7ffff=
f]
[    1.346563] pci 0000:00:08.1:   bridge window [mem 0xf800000000-0xf80ff=
fffff 64bit pref]
[    1.346570] pci 0000:00:08.2: PCI bridge to [bus 73]
[    1.346574] pci 0000:00:08.2:   bridge window [mem 0xdda00000-0xddaffff=
f]
[    1.346579] pci 0000:00:08.2:   bridge window [mem 0xf810000000-0xf8100=
fffff 64bit pref]
[    1.346585] pci 0000:00:08.3: PCI bridge to [bus 74]
[    1.346590] pci 0000:00:08.3:   bridge window [mem 0xdd800000-0xdd9ffff=
f]
[    1.346597] pci_bus 0000:00: resource 4 [io  0x0000-0x03af window]
[    1.346600] pci_bus 0000:00: resource 5 [io  0x03e0-0x0cf7 window]
[    1.346603] pci_bus 0000:00: resource 6 [io  0x03b0-0x03df window]
[    1.346607] pci_bus 0000:00: resource 7 [io  0x0d00-0xffff window]
[    1.346610] pci_bus 0000:00: resource 8 [mem 0x000a0000-0x000dffff wind=
ow]
[    1.346613] pci_bus 0000:00: resource 9 [mem 0xf2000000-0xf6ffffff wind=
ow]
[    1.346617] pci_bus 0000:00: resource 10 [mem 0xf0000000-0xf1ffffff win=
dow]
[    1.346621] pci_bus 0000:00: resource 11 [mem 0xa0000000-0xdfffffff win=
dow]
[    1.346624] pci_bus 0000:00: resource 12 [mem 0x1060000000-0xfcffffffff=
 window]
[    1.346628] pci_bus 0000:01: resource 1 [mem 0xddb00000-0xddbfffff]
[    1.346631] pci_bus 0000:02: resource 0 [io  0xf000-0xffff]
[    1.346634] pci_bus 0000:02: resource 1 [mem 0xdca00000-0xdd0fffff]
[    1.346638] pci_bus 0000:03: resource 0 [io  0xf000-0xffff]
[    1.346641] pci_bus 0000:03: resource 1 [mem 0xdca00000-0xdd0fffff]
[    1.346644] pci_bus 0000:05: resource 0 [io  0xf000-0xffff]
[    1.346647] pci_bus 0000:05: resource 1 [mem 0xdd000000-0xdd0fffff]
[    1.346650] pci_bus 0000:06: resource 1 [mem 0xdca00000-0xdccfffff]
[    1.346654] pci_bus 0000:0c: resource 1 [mem 0xdcf00000-0xdcffffff]
[    1.346657] pci_bus 0000:0d: resource 1 [mem 0xdce00000-0xdcefffff]
[    1.346660] pci_bus 0000:0e: resource 0 [io  0x8000-0xdfff]
[    1.346663] pci_bus 0000:0e: resource 1 [mem 0xac000000-0xdc7fffff]
[    1.346667] pci_bus 0000:0e: resource 2 [mem 0xb800000000-0xf7ffffffff =
64bit pref]
[    1.346670] pci_bus 0000:0f: resource 0 [io  0x8000-0xdfff]
[    1.346673] pci_bus 0000:0f: resource 1 [mem 0xac000000-0xdc7fffff]
[    1.346677] pci_bus 0000:0f: resource 2 [mem 0xb800000000-0xf7ffffffff =
64bit pref]
[    1.346680] pci_bus 0000:10: resource 0 [io  0xb000-0xdfff]
[    1.346683] pci_bus 0000:10: resource 1 [mem 0xc4000000-0xdbffffff]
[    1.346687] pci_bus 0000:10: resource 2 [mem 0xd800000000-0xf7ffffffff =
64bit pref]
[    1.346690] pci_bus 0000:11: resource 0 [io  0xb000-0xdfff]
[    1.346693] pci_bus 0000:11: resource 1 [mem 0xc4000000-0xc45fffff]
[    1.346696] pci_bus 0000:11: resource 2 [mem 0xd800000000-0xd8005fffff =
64bit pref]
[    1.346700] pci_bus 0000:13: resource 0 [io  0xb000-0xbfff]
[    1.346703] pci_bus 0000:13: resource 1 [mem 0xc4000000-0xc41fffff]
[    1.346706] pci_bus 0000:13: resource 2 [mem 0xd800000000-0xd8001fffff =
64bit pref]
[    1.346710] pci_bus 0000:14: resource 0 [io  0xc000-0xcfff]
[    1.346713] pci_bus 0000:14: resource 1 [mem 0xc4200000-0xc43fffff]
[    1.346716] pci_bus 0000:14: resource 2 [mem 0xd800200000-0xd8003fffff =
64bit pref]
[    1.346720] pci_bus 0000:15: resource 0 [io  0xd000-0xdfff]
[    1.346723] pci_bus 0000:15: resource 1 [mem 0xc4400000-0xc45fffff]
[    1.346726] pci_bus 0000:15: resource 2 [mem 0xd800400000-0xd8005fffff =
64bit pref]
[    1.346730] pci_bus 0000:40: resource 0 [io  0x8000-0xafff]
[    1.346733] pci_bus 0000:40: resource 1 [mem 0xac000000-0xc3ffffff]
[    1.346736] pci_bus 0000:40: resource 2 [mem 0xb800000000-0xd7ffffffff =
64bit pref]
[    1.346740] pci_bus 0000:70: resource 1 [mem 0xdc400000-0xdc7fffff]
[    1.346743] pci_bus 0000:71: resource 1 [mem 0xdc000000-0xdc3fffff]
[    1.346747] pci_bus 0000:72: resource 0 [io  0xe000-0xefff]
[    1.346750] pci_bus 0000:72: resource 1 [mem 0xdd200000-0xdd7fffff]
[    1.346753] pci_bus 0000:72: resource 2 [mem 0xf800000000-0xf80fffffff =
64bit pref]
[    1.346757] pci_bus 0000:73: resource 1 [mem 0xdda00000-0xddafffff]
[    1.346760] pci_bus 0000:73: resource 2 [mem 0xf810000000-0xf8100fffff =
64bit pref]
[    1.346764] pci_bus 0000:74: resource 1 [mem 0xdd800000-0xdd9fffff]
[    1.346958] pci 0000:00:00.0: enhanced atomics disabled
[    1.347378] pci 0000:72:00.1: D0 power state depends on 0000:72:00.0
[    1.347912] PCI: CLS 64 bytes, default 64
[    1.347942] NET: Registered PF_INET6 protocol family
[    1.348105] Segment Routing with IPv6
[    1.348113] In-situ OAM (IOAM) with IPv6
[    1.348176] pci 0000:00:00.2: AMD-Vi: IOMMU performance counters suppor=
ted
[    1.348277] pci 0000:00:01.0: Adding to iommu group 0
[    1.348310] pci 0000:00:01.2: Adding to iommu group 1
[    1.348391] pci 0000:00:02.0: Adding to iommu group 2
[    1.348423] pci 0000:00:02.1: Adding to iommu group 3
[    1.348451] pci 0000:00:02.2: Adding to iommu group 4
[    1.348491] pci 0000:00:03.0: Adding to iommu group 5
[    1.348532] pci 0000:00:04.0: Adding to iommu group 6
[    1.348622] pci 0000:00:08.0: Adding to iommu group 7
[    1.348654] pci 0000:00:08.1: Adding to iommu group 8
[    1.348683] pci 0000:00:08.2: Adding to iommu group 9
[    1.348712] pci 0000:00:08.3: Adding to iommu group 10
[    1.348767] pci 0000:00:14.0: Adding to iommu group 11
[    1.348793] pci 0000:00:14.3: Adding to iommu group 11
[    1.348937] pci 0000:00:18.0: Adding to iommu group 12
[    1.348964] pci 0000:00:18.1: Adding to iommu group 12
[    1.348991] pci 0000:00:18.2: Adding to iommu group 12
[    1.349017] pci 0000:00:18.3: Adding to iommu group 12
[    1.349044] pci 0000:00:18.4: Adding to iommu group 12
[    1.349073] pci 0000:00:18.5: Adding to iommu group 12
[    1.349100] pci 0000:00:18.6: Adding to iommu group 12
[    1.349127] pci 0000:00:18.7: Adding to iommu group 12
[    1.349160] pci 0000:01:00.0: Adding to iommu group 13
[    1.349192] pci 0000:02:00.0: Adding to iommu group 14
[    1.349228] pci 0000:03:00.0: Adding to iommu group 15
[    1.349262] pci 0000:03:02.0: Adding to iommu group 16
[    1.349296] pci 0000:03:03.0: Adding to iommu group 17
[    1.349331] pci 0000:03:04.0: Adding to iommu group 18
[    1.349366] pci 0000:03:05.0: Adding to iommu group 19
[    1.349402] pci 0000:03:06.0: Adding to iommu group 20
[    1.349435] pci 0000:03:07.0: Adding to iommu group 21
[    1.349469] pci 0000:03:08.0: Adding to iommu group 22
[    1.349504] pci 0000:03:0c.0: Adding to iommu group 23
[    1.349539] pci 0000:03:0d.0: Adding to iommu group 24
[    1.349547] pci 0000:05:00.0: Adding to iommu group 16
[    1.349555] pci 0000:06:00.0: Adding to iommu group 17
[    1.349563] pci 0000:0c:00.0: Adding to iommu group 23
[    1.349571] pci 0000:0d:00.0: Adding to iommu group 24
[    1.349602] pci 0000:0e:00.0: Adding to iommu group 25
[    1.349638] pci 0000:0f:00.0: Adding to iommu group 26
[    1.349672] pci 0000:0f:01.0: Adding to iommu group 27
[    1.349707] pci 0000:0f:02.0: Adding to iommu group 28
[    1.349740] pci 0000:0f:03.0: Adding to iommu group 29
[    1.349749] pci 0000:10:00.0: Adding to iommu group 26
[    1.349770] pci 0000:11:00.0: Adding to iommu group 26
[    1.349782] pci 0000:11:01.0: Adding to iommu group 26
[    1.349795] pci 0000:11:02.0: Adding to iommu group 26
[    1.349807] pci 0000:11:03.0: Adding to iommu group 26
[    1.349819] pci 0000:11:04.0: Adding to iommu group 26
[    1.349827] pci 0000:70:00.0: Adding to iommu group 28
[    1.349837] pci 0000:71:00.0: Adding to iommu group 29
[    1.349886] pci 0000:72:00.0: Adding to iommu group 30
[    1.349915] pci 0000:72:00.1: Adding to iommu group 31
[    1.349943] pci 0000:72:00.2: Adding to iommu group 32
[    1.349971] pci 0000:72:00.3: Adding to iommu group 33
[    1.349999] pci 0000:72:00.4: Adding to iommu group 34
[    1.350027] pci 0000:72:00.6: Adding to iommu group 35
[    1.350056] pci 0000:73:00.0: Adding to iommu group 36
[    1.350087] pci 0000:73:00.1: Adding to iommu group 37
[    1.350117] pci 0000:74:00.0: Adding to iommu group 38
[    1.350146] pci 0000:74:00.3: Adding to iommu group 39
[    1.350174] pci 0000:74:00.4: Adding to iommu group 40
[    1.352772] AMD-Vi: Extended features (0x246577efa2254afa, 0x0): PPR NX=
 GT [5] IA GA PC GA_vAPIC PerfOpt
[    1.352785] AMD-Vi: Interrupt remapping enabled
[    1.740789] AMD-Vi: Virtual APIC enabled
[    1.740824] PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
[    1.740828] software IO TLB: mapped [mem 0x000000007b3e8000-0x000000007=
f3e8000] (64MB)
[    1.740863] ACPI: bus type thunderbolt registered
[    1.741018] thunderbolt 0000:71:00.0: enabling device (0000 -> 0002)
[    1.741075] thunderbolt 0000:71:00.0: IOMMU DMA protection is enabled
[    1.741080] thunderbolt 0000:71:00.0: total paths: 21
[    1.742021] thunderbolt 0000:71:00.0: allocating TX ring 0 of size 10
[    1.742102] thunderbolt 0000:71:00.0: allocating RX ring 0 of size 10
[    1.742177] thunderbolt 0000:71:00.0: control channel created
[    1.742180] thunderbolt 0000:71:00.0: using software connection manager
[    1.742315] thunderbolt 0000:71:00.0: created link from 0000:0f:00.0
[    1.742336] thunderbolt 0000:71:00.0: created link from 0000:0f:01.0
[    1.742408] thunderbolt 0000:71:00.0: NHI initialized, starting thunder=
bolt
[    1.742410] thunderbolt 0000:71:00.0: control channel starting...
[    1.742411] thunderbolt 0000:71:00.0: starting TX ring 0
[    1.742428] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[    1.742430] thunderbolt 0000:71:00.0: starting RX ring 0
[    1.742436] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[    1.742443] thunderbolt 0000:71:00.0: security level set to user
[    1.742619] thunderbolt 0000:71:00.0: current switch config:
[    1.742621] thunderbolt 0000:71:00.0:  USB4 Switch: 174c:2428 (Revision=
: 0, TB Version: 32)
[    1.742623] thunderbolt 0000:71:00.0:   Max Port Number: 11
[    1.742624] thunderbolt 0000:71:00.0:   Config:
[    1.742626] thunderbolt 0000:71:00.0:    Upstream Port Number: 5 Depth:=
 0 Route String: 0x0 Enabled: 1, PlugEventsDelay: 255ms
[    1.742628] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[    1.744451] thunderbolt 0000:71:00.0: initializing Switch at 0x0 (depth=
: 0, up port: 5)
[    1.746781] thunderbolt 0000:71:00.0: 0: credit allocation parameters:
[    1.746784] thunderbolt 0000:71:00.0: 0:  USB3: 64
[    1.746786] thunderbolt 0000:71:00.0: 0:  DP AUX: 2
[    1.746789] thunderbolt 0000:71:00.0: 0:  DP main: 0
[    1.746791] thunderbolt 0000:71:00.0: 0:  PCIe: 64
[    1.746794] thunderbolt 0000:71:00.0: 0:  DMA: 32
[    1.749071] thunderbolt 0000:71:00.0: 0: DROM version: 1
[    1.749759] thunderbolt 0000:71:00.0: 0: uid: 0x5a447f00174c872d
[    1.750522] thunderbolt 0000:71:00.0:  Port 1: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.750526] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.750529] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.750531] thunderbolt 0000:71:00.0:   NFC Credits: 0x4ae00000
[    1.750534] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.751229] thunderbolt 0000:71:00.0:  Port 2: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.751233] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.751235] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.751238] thunderbolt 0000:71:00.0:   NFC Credits: 0x8ae00000
[    1.751240] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.752002] thunderbolt 0000:71:00.0:  Port 3: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.752005] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.752007] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.752010] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[    1.752012] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.752699] thunderbolt 0000:71:00.0:  Port 4: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.752702] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.752704] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.752707] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[    1.752709] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.752864] thunderbolt 0000:71:00.0:  Port 5: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: NHI (0x2))
[    1.752868] thunderbolt 0000:71:00.0:   Max hop id (in/out): 20/27
[    1.752870] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.752872] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.752875] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753030] thunderbolt 0000:71:00.0:  Port 6: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[    1.753034] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    1.753036] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753038] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753041] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753196] thunderbolt 0000:71:00.0:  Port 7: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[    1.753199] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    1.753202] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753204] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753206] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753362] thunderbolt 0000:71:00.0:  Port 8: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[    1.753365] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[    1.753368] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753370] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753372] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753527] thunderbolt 0000:71:00.0:  Port 9: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[    1.753531] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[    1.753533] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.753535] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753537] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753693] thunderbolt 0000:71:00.0:  Port 10: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[    1.753696] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[    1.753699] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.753701] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753703] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753859] thunderbolt 0000:71:00.0:  Port 11: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[    1.753862] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[    1.753864] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.753867] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.753869] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.753871] thunderbolt 0000:71:00.0: 0: running quirk_stuck_pending
[    1.753878] thunderbolt 0000:71:00.0: 0:5: pending bit does not clear, =
reading it once
[    1.755783] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[    1.755861] thunderbolt 0000:71:00.0: 0: TMU: current mode: bi-directio=
nal, HiFi
[    1.757137] thunderbolt 0000:71:00.0: 0: NVM version 200011.240521
[    1.757277] thunderbolt 0000:71:00.0: 0: TMU: mode change bi-directiona=
l, HiFi -> uni-directional, LowRes requested
[    1.757612] thunderbolt 0000:71:00.0: 0: TMU: mode set to: uni-directio=
nal, LowRes
[    1.757851] thunderbolt 0000:71:00.0: 0: resetting
[    1.758853] thunderbolt 0000:71:00.0: acking hot unplug event on 0:1
[    1.790855] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[    1.791276] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[    1.791288] thunderbolt 0000:71:00.0: 0:1: got unplug event for disconn=
ected port, ignoring
[    1.791549] RAPL PMU: API unit is 2^-32 Joules, 2 fixed counters, 16384=
0 ms ovfl timer
[    1.791557] RAPL PMU: hw unit of domain package 2^-16 Joules
[    1.791562] RAPL PMU: hw unit of domain core 2^-16 Joules
[    1.791568] LVT offset 0 assigned for vector 0x400
[    1.791721] perf: AMD IBS detected (0x00000bff)
[    1.791841] amd_uncore: 4 amd_df counters detected
[    1.791859] amd_uncore: 6 amd_l3 counters detected
[    1.791870] amd_uncore: 4 amd_umc_0 counters detected
[    1.791883] amd_uncore: 4 amd_umc_1 counters detected
[    1.791894] amd_uncore: 4 amd_umc_2 counters detected
[    1.791903] amd_uncore: 4 amd_umc_3 counters detected
[    1.792014] perf/amd_iommu: Detected AMD IOMMU #0 (2 banks, 4 counters/=
bank).
[    1.792056] kvm_amd: TSC scaling supported
[    1.792061] kvm_amd: Nested Virtualization enabled
[    1.792066] kvm_amd: Nested Paging enabled
[    1.792071] kvm_amd: LBR virtualization supported
[    1.792078] kvm_amd: AVIC enabled
[    1.792081] kvm_amd: x2AVIC enabled (max 512 vCPUs)
[    1.792086] kvm_amd: Virtual GIF supported
[    1.792089] kvm_amd: Virtual NMI enabled
[    1.796648] mce: Machine check injector initialized
[    1.798351] Initialise system trusted keyrings
[    1.798398] workingset: timestamp_bits=3D46 (anon: 41) max_order=3D24 b=
ucket_order=3D0 (anon: 0)
[    1.798496] squashfs: version 4.0 (2009/01/31) Phillip Lougher
[    1.798532] Key type nfs_keyring registered
[    1.798599] NFS: Registering the id_resolver key type
[    1.798603] Key type id_resolver registered
[    1.798606] Key type id_legacy registered
[    1.798609] nfs4filelayout_init: NFSv4 File Layout Driver Registering..=
.
[    1.798613] nfs4flexfilelayout_init: NFSv4 Flexfile Layout Driver Regis=
tering...
[    1.798653] fuse: init (API version 7.47)
[    1.798770] SGI XFS with security attributes, no debug enabled
[    1.799004] cryptd: max_cpu_qlen set to 1000
[    1.803643] NET: Registered PF_ALG protocol family
[    1.803651] Key type asymmetric registered
[    1.803654] Asymmetric key parser 'x509' registered
[    1.803665] Block layer SCSI generic (bsg) driver version 0.4 loaded (m=
ajor 249)
[    1.803669] io scheduler mq-deadline registered
[    1.803671] io scheduler kyber registered
[    1.803686] io scheduler bfq registered
[    1.805251] pcieport 0000:00:01.2: PME: Signaling with IRQ 49
[    1.805521] pcieport 0000:00:02.1: PME: Signaling with IRQ 50
[    1.805777] pcieport 0000:00:02.2: PME: Signaling with IRQ 51
[    1.806041] pcieport 0000:00:08.1: PME: Signaling with IRQ 52
[    1.806350] pcieport 0000:00:08.2: PME: Signaling with IRQ 53
[    1.806578] pcieport 0000:00:08.3: PME: Signaling with IRQ 54
[    1.809106] pcieport 0000:0f:00.0: pciehp: Slot #0 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[    1.809595] pcieport 0000:0f:00.0: pciehp: Slot(0): Card not present
[    1.809606] pci_bus 0000:12: busn_res: [bus 12] is released
[    1.809912] pci_bus 0000:13: busn_res: [bus 13] is released
[    1.810007] pcieport 0000:0f:01.0: pciehp: Slot #0 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[    1.810209] pci_bus 0000:14: busn_res: [bus 14] is released
[    1.810473] pci_bus 0000:15: busn_res: [bus 15] is released
[    1.810737] pci_bus 0000:16: busn_res: [bus 16] is released
[    1.811020] pci_bus 0000:11: busn_res: [bus 11-16] is released
[    1.814542] input: Power Button as /devices/platform/PNP0C0C:00/input/i=
nput0
[    1.814572] ACPI: button: Power Button [PWRB]
[    1.814617] input: Power Button as /devices/platform/LNXPWRBN:00/input/=
input1
[    1.814660] ACPI: button: Power Button [PWRF]
[    1.814786] ACPI: video: Video Device [VGA] (multi-head: yes  rom: no  =
post: no)
[    1.815088] input: Video Bus as /devices/pci0000:00/0000:00:08.1/acpi.v=
ideo_bus.0/input/input2
[    1.815140] Monitor-Mwait will be used to enter C-1 state
[    1.818692] Estimated ratio of average max frequency by base frequency =
(times 1024): 1143
[    1.819292] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
[    1.820406] Non-volatile memory driver v1.3
[    1.820811] ACPI: bus type drm_connector registered
[    1.820843] [drm:amdgpu_atif_pci_probe_handle.isra.0] Found ATIF handle=
 \_SB_.PCI0.GP17.VGA_.ATIF
[    1.821031] [drm:amdgpu_atif_verify_interface.constprop.0] ATIF version=
 1
[    1.821035] [drm:amdgpu_atcs_pci_probe_handle.isra.0] Found ATCS handle=
 \_SB_.PCI0.GP17.VGA_.ATCS
[    1.821837] [drm:amdgpu_atcs_verify_interface.constprop.0] ATCS version=
 1
[    1.822028] [drm:amdgpu_atif_get_notification_params.constprop.0] SYSTE=
M_PARAMS: mask =3D 0x1, flags =3D 0x3
[    1.822031] [drm:amdgpu_atif_get_notification_params.constprop.0] Notif=
ication enabled, command code =3D 0x81
[    1.834699] [drm:amdgpu_acpi_enumerate_xcc.isra.0] No matching acpi dev=
ice found for AMD3000
[    1.834772] amdgpu: Virtual CRAT table created for CPU
[    1.834788] amdgpu: Topology: Add CPU node
[    1.834953] stackdepot: allocating hash table of 1048576 entries via kv=
calloc
[    1.836907] stackdepot: allocating space for 8192 stack pools via kvcal=
loc
[    1.836943] amdgpu 0000:72:00.0: enabling device (0006 -> 0007)
[    1.837013] amdgpu 0000:72:00.0: initializing kernel modesetting (IP DI=
SCOVERY 0x1002:0x15BF 0x1458:0xD000 0x06).
[    1.837035] amdgpu 0000:72:00.0: register mmio base: 0xDD700000
[    1.837038] amdgpu 0000:72:00.0: register mmio size: 524288
[    1.837208] amdgpu 0000:72:00.0: [drm:amdgpu_discovery_init] use ip dis=
covery information from memory
[    1.840586] amdgpu 0000:72:00.0: detected ip block number 0 <common_v1_=
0_0> (soc21_common)
[    1.840591] amdgpu 0000:72:00.0: detected ip block number 1 <gmc_v11_0_=
0> (gmc_v11_0)
[    1.840596] amdgpu 0000:72:00.0: detected ip block number 2 <ih_v6_0_0>=
 (ih_v6_0)
[    1.840600] amdgpu 0000:72:00.0: detected ip block number 3 <psp_v13_0_=
4> (psp)
[    1.840604] amdgpu 0000:72:00.0: detected ip block number 4 <smu_v13_0_=
0> (smu)
[    1.840608] amdgpu 0000:72:00.0: detected ip block number 5 <dce_v1_0_0=
> (dm)
[    1.840612] amdgpu 0000:72:00.0: detected ip block number 6 <gfx_v11_0_=
0> (gfx_v11_0)
[    1.840616] amdgpu 0000:72:00.0: detected ip block number 7 <sdma_v6_0_=
0> (sdma_v6_0)
[    1.840620] amdgpu 0000:72:00.0: detected ip block number 8 <vcn_v4_0_0=
> (vcn_v4_0)
[    1.840624] amdgpu 0000:72:00.0: detected ip block number 9 <jpeg_v4_0_=
0> (jpeg_v4_0)
[    1.840628] amdgpu 0000:72:00.0: detected ip block number 10 <mes_v11_0=
_0> (mes_v11_0)
[    1.840651] amdgpu 0000:72:00.0: Fetched VBIOS from VFCT
[    1.840656] amdgpu 0000:72:00.0: [drm] ATOM BIOS: 113-PHXGENERIC-001, b=
uild: 00132130, ver: 022.012.000.028.000001, 2024/12/10
[    1.841827] amdgpu 0000:72:00.0: vgaarb: deactivate vga console
[    1.841831] amdgpu 0000:72:00.0: Trusted Memory Zone (TMZ) feature enab=
led
[    1.841866] amdgpu 0000:72:00.0: vm size is 262144 GB, 4 levels, block =
size is 9-bit, fragment size is 9-bit
[    1.841890] amdgpu 0000:72:00.0: VRAM: 2048M 0x0000008000000000 - 0x000=
000807FFFFFFF (2048M used)
[    1.841895] amdgpu 0000:72:00.0: GART: 512M 0x00007FFF00000000 - 0x0000=
7FFF1FFFFFFF
[    1.841908] amdgpu 0000:72:00.0: [drm] Detected VRAM RAM=3D2048M, BAR=
=3D2048M
[    1.841911] amdgpu 0000:72:00.0: [drm] RAM width 64bits DDR5
[    1.842115] amdgpu 0000:72:00.0:  2048M of VRAM memory ready
[    1.842119] amdgpu 0000:72:00.0:  30929M of GTT memory ready.
[    1.842162] amdgpu 0000:72:00.0: [drm] GART: num cpu pages 131072, num =
gpu pages 131072
[    1.842643] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[    1.843058] amdgpu 0000:72:00.0: [drm] Loading DMUB firmware via PSP: v=
ersion=3D0x08006500
[    1.843468] amdgpu 0000:72:00.0: [VCN instance 0] Found VCN firmware Ve=
rsion ENC: 1.24 DEC: 9 VEP: 0 Revision: 55
[    1.843608] amdgpu 0000:72:00.0: MES: vmid_uq_mask_mmhub 0x0000ff00, vm=
id_uq_mask_gfxhub 0x0000ff00
[    1.843613] amdgpu 0000:72:00.0: MES: gfx_hqd_mask 0x00000002, compute_=
hqd_mask 0x0000000c, sdma_hqd_mask 0x000000fc
[    1.868811] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[    2.549072] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[    2.557072] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[    2.557079] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[    2.557437] amdgpu 0000:72:00.0: smu driver if version =3D 0x00000008, =
smu fw if version =3D 0x00000008, smu fw program =3D 0, smu fw version =3D=
 0x004c7500 (76.117.0)
[    2.585484] amdgpu 0000:72:00.0: SMU is initialized successfully!
[    2.585489] [drm:amdgpu_dm_irq_init] DM_IRQ
[    2.585521] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] Seamless boot req=
uested
[    2.585679] [drm:dal_firmware_parser_init_cmd_tbl] Don't enable_disp_po=
wer_gating enable_crtc for v0
[    2.586341] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 number of connectors: 5
[    2.586346] [drm:create_links] DC: create_links: connectors_num: physic=
al:5, virtual:1
[    2.586349] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 0, link_index: 0
[    2.586353] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 12
[    2.586359] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.586363] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 0
[    2.586367] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.586392] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.586395] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 0
[    2.586398] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.586401] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 0
[    2.586404] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.586406] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[0] descr=
iption: signal: HDMI: TYPE A
[    2.586409] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.586412] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.586414] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 3
[    2.586416] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.586419] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 0
[    2.586428] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.586431] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 2, link_index: 1
[    2.586433] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 12
[    2.586436] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.586440] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 2
[    2.586442] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.586450] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.586453] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 2
[    2.586456] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.586458] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 0
[    2.586460] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.586462] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[2] descr=
iption: signal: HDMI: TYPE A
[    2.586465] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.586467] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.586469] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 4
[    2.586472] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.586474] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 0
[    2.586485] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.586487] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 3, link_index: 2
[    2.586490] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 19
[    2.586493] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.586495] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 3
[    2.586498] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.586505] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.586508] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 3
[    2.586510] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.586512] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 1
[    2.586515] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.586517] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[3] descr=
iption: signal: Display Port
[    2.586519] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.586522] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.586524] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 1
[    2.586526] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.586528] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 2
[    2.586540] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.586542] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 4, link_index: 3
[    2.586545] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 19
[    2.586547] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.586550] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 4
[    2.586552] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.586560] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.586562] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 4
[    2.586565] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.586567] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 1
[    2.586570] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.586572] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[4] descr=
iption: signal: Display Port
[    2.586574] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.586577] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.586579] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 2
[    2.586581] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.586583] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 2
[    2.586595] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.586597] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 end
[    2.586600] amdgpu 0000:72:00.0: [drm:link_create] Connector[0] descrip=
tion:signal 32
[    2.586603] amdgpu 0000:72:00.0: [drm:link_create] Connector[1] descrip=
tion:signal 32
[    2.586607] amdgpu 0000:72:00.0: [drm:link_create] Connector[2] descrip=
tion:signal 32
[    2.586610] amdgpu 0000:72:00.0: [drm:link_create] Connector[3] descrip=
tion:signal 32
[    2.586664] amdgpu 0000:72:00.0: [drm:dc_create] Display Core initializ=
ed
[    2.586666] amdgpu 0000:72:00.0: [drm] Display Core v3.2.401 initialize=
d on DCN 3.1.4
[    2.586671] amdgpu 0000:72:00.0: [drm] DP-HDMI FRL PCON supported
[    2.589254] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[    2.590094] amdgpu 0000:72:00.0: [drm:dc_disable_dangling_timing_genera=
tors] dc_disable_dangling_timing_generators: powering down dangling hw blo=
cks to allow idle
[    2.590099] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[    2.590105] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[    2.590110] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[    2.590116] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    2.617089] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] freesync_module i=
nit done 000000002c922d0b.
[    2.617161] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] hdcp_workqueue in=
it done 00000000c3752cbb.
[    2.617297] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] dc_enable_dmub_ou=
tbox: dmub outbox notifications enabled
[    2.617912] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000060c93599 for: dal_src=3D96, irq context=3D0
[    2.618052] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618058] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[    2.618067] amdgpu 0000:72:00.0: [drm] HDMI-A-1: PSR support 0, DC PSR =
ver -1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618108] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618112] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618115] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[    2.618118] amdgpu 0000:72:00.0: [drm] HDMI-A-2: PSR support 0, DC PSR =
ver -1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618165] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618169] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618172] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[    2.618174] amdgpu 0000:72:00.0: [drm] DP-1: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618217] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618221] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618224] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: dc_sink didn't change.
[    2.618226] amdgpu 0000:72:00.0: [drm] DP-2: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618286] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618302] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618305] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618308] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618311] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[    2.618314] amdgpu 0000:72:00.0: [drm] DP-3: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618370] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618385] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618388] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618391] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618394] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[    2.618396] amdgpu 0000:72:00.0: [drm] DP-4: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618457] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618471] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618474] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618478] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618481] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[    2.618483] amdgpu 0000:72:00.0: [drm] DP-5: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618539] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618554] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.618557] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.618561] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.618565] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[    2.618567] amdgpu 0000:72:00.0: [drm] DP-6: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.618578] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618582] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618585] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618588] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618591] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618594] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618597] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618600] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618603] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.618606] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000ed12214e for: dal_src=3D84, irq context=3D1
[    2.618610] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000ec4b00ba for: dal_src=3D85, irq context=3D1
[    2.618612] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000044d1dfea for: dal_src=3D86, irq context=3D1
[    2.618615] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000004dc81882 for: dal_src=3D87, irq context=3D1
[    2.618617] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000dcf4d249 for: dal_src=3D72, irq context=3D1
[    2.618620] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000bf379789 for: dal_src=3D73, irq context=3D1
[    2.618622] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000eb0fb215 for: dal_src=3D74, irq context=3D1
[    2.618625] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000003f5d70c2 for: dal_src=3D75, irq context=3D1
[    2.618628] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000496e5354 for: dal_src=3D1, irq context=3D0
[    2.618630] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000000ac29253 for: dal_src=3D3, irq context=3D0
[    2.618633] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000006d19bd7c for: dal_src=3D4, irq context=3D0
[    2.618635] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000003289b09d for: dal_src=3D10, irq context=3D0
[    2.618638] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000d111655c for: dal_src=3D5, irq context=3D0
[    2.618641] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000e0c61e29 for: dal_src=3D11, irq context=3D0
[    2.618643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] amdgpu: No eDP de=
tected, skip initializing power module
[    2.618770] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] KMS initialized.
[    2.627060] kfd kfd: Allocated 3969056 bytes on gart
[    2.627078] kfd kfd: Total number of KFD nodes to be created: 1
[    2.627181] amdgpu: Virtual CRAT table created for GPU
[    2.627351] amdgpu: Topology: Add GPU node [0x1002:0x15bf]
[    2.627355] kfd kfd: added device 1002:15bf
[    2.627369] amdgpu 0000:72:00.0: SE 1, SH per SE 2, CU per SH 6, active=
_cu_number 12
[    2.627376] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[    2.627380] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[    2.627383] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[    2.627387] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[    2.627390] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[    2.627394] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[    2.627397] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[    2.627401] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[    2.627404] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[    2.627408] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[    2.627411] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[    2.627415] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[    2.627418] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[    2.627422] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[    2.628389] amdgpu 0000:72:00.0: [drm:amdgpu_device_init] Failed to par=
se UMA carveout info from VBIOS: -19
[    2.628514] amdgpu 0000:72:00.0: Runtime PM not available
[    2.628727] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:431:HDMI-A-1] adding connector to sysfs
[    2.628766] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:431:HDMI-A-1] generating connector hotplug event
[    2.628772] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:441:HDMI-A-2] adding connector to sysfs
[    2.628804] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:441:HDMI-A-2] generating connector hotplug event
[    2.628810] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:448:DP-1] adding connector to sysfs
[    2.628906] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:448:DP-1] generating connector hotplug event
[    2.628911] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:456:DP-2] adding connector to sysfs
[    2.629015] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[    2.629020] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:463:DP-3] adding connector to sysfs
[    2.629111] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:463:DP-3] generating connector hotplug event
[    2.629116] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:470:DP-4] adding connector to sysfs
[    2.629205] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:470:DP-4] generating connector hotplug event
[    2.629210] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:477:DP-5] adding connector to sysfs
[    2.629298] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:477:DP-5] generating connector hotplug event
[    2.629303] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:484:DP-6] adding connector to sysfs
[    2.629403] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:484:DP-6] generating connector hotplug event
[    2.629408] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:491:Writeback-1] adding connector to sysfs
[    2.629431] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:491:Writeback-1] generating connector hotplug event
[    2.629436] amdgpu 0000:72:00.0: [drm] Registered 4 planes with drm pan=
ic
[    2.629803] [drm] Initialized amdgpu 3.65.0 for 0000:72:00.0 on minor 0
[    2.631623] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[    2.631629] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[    2.631633] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] status updated from unknown to disconnect=
ed
[    2.631636] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[    2.631639] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[    2.631642] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] status updated from unknown to disconnect=
ed
[    2.631645] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[    2.631647] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[    2.631651] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] status updated from unknown to disconnected
[    2.631653] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[    2.631656] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[    2.631659] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from unknown to disconnected
[    2.631661] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] disconnected
[    2.631664] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[    2.631666] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] status updated from unknown to disconnected
[    2.631669] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[    2.631671] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[    2.631674] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] status updated from unknown to disconnected
[    2.631676] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[    2.631679] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[    2.631682] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] status updated from unknown to disconnected
[    2.631684] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[    2.631687] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[    2.631689] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] status updated from unknown to disconnected
[    2.631692] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[    2.631695] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] No conn=
ectors reported connected with modes
[    2.631698] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[    2.631702] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[    2.631705] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[    2.631709] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? no
[    2.631712] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[    2.631715] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[    2.631717] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[    2.631720] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[    2.631724] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[    2.631727] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 16384x16384 config
[    2.631732] amdgpu 0000:72:00.0: [drm:__drm_fb_helper_initial_config_an=
d_unlock] test CRTC 0 primary plane
[    2.631736] amdgpu 0000:72:00.0: [drm] Cannot find any crtc or sizes
[    2.631754] [drm] pre_validate_dsc:1825 MST_DSC dsc precompute is not n=
eeded
[    2.631765] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631773] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631778] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631782] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631786] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631789] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631793] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631797] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631801] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.631804] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.636256] brd: module loaded
[    2.637899] loop: module loaded
[    2.638082] Loading iSCSI transport class v2.0-870.
[    2.638177] st: Version 20160209, fixed bufsize 32768, s/g segs 256
[    2.638206] SCSI Media Changer driver v0.25=20
[    2.638223] Key type psk registered
[    2.638483] nvme 0000:01:00.0: platform quirk: setting simple suspend
[    2.638589] nvme nvme0: pci function 0000:01:00.0
[    2.638792] ahci 0000:0d:00.0: SSS flag set, parallel bus scan disabled
[    2.638849] ahci 0000:0d:00.0: AHCI vers 0001.0301, 32 command slots, 6=
 Gbps, SATA mode
[    2.638854] ahci 0000:0d:00.0: 4/6 ports implemented (port mask 0xf)
[    2.638857] ahci 0000:0d:00.0: flags: 64bit ncq sntf stag pm led clo on=
ly pmp pio slum part sxs deso sadm sds apst=20
[    2.639505] scsi host0: ahci
[    2.639653] scsi host1: ahci
[    2.639766] scsi host2: ahci
[    2.639873] scsi host3: ahci
[    2.639988] scsi host4: ahci
[    2.640093] scsi host5: ahci
[    2.640153] ata1: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce801=
00 irq 68 lpm-pol 1 ext
[    2.640159] ata2: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce801=
80 irq 68 lpm-pol 1 ext
[    2.640164] ata3: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce802=
00 irq 68 lpm-pol 1 ext
[    2.640168] ata4: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce802=
80 irq 68 lpm-pol 1 ext
[    2.640172] ata5: DUMMY
[    2.640174] ata6: DUMMY
[    2.651481] nvme nvme0: D3 entry latency set to 10 seconds
[    2.652493] nvme nvme0: passthrough uses implicit buffer lengths
[    2.657424] nvme nvme0: 16/0/0 default/read/poll queues
[    2.661537]  nvme0n1: p1 p2
[    2.662671] r8169 0000:05:00.0 eth0: RTL8125D, 10:ff:e0:67:3d:cd, XID 6=
88, IRQ 86 (1 total)
[    2.662678] r8169 0000:05:00.0 eth0: jumbo features [frames: 16362 byte=
s, tx checksumming: ko]
[    2.662802] xhci_hcd 0000:0c:00.0: xHCI Host Controller
[    2.662809] xhci_hcd 0000:0c:00.0: new USB bus registered, assigned bus=
 number 1
[    2.718921] xhci_hcd 0000:0c:00.0: hcc params 0x0200ef81 hci version 0x=
110 quirks 0x0000000000000010
[    2.719634] xhci_hcd 0000:0c:00.0: xHCI Host Controller
[    2.719639] xhci_hcd 0000:0c:00.0: new USB bus registered, assigned bus=
 number 2
[    2.719644] xhci_hcd 0000:0c:00.0: Host supports USB 3.2 Enhanced Super=
Speed
[    2.719839] usb usb1: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.719879] usb usb1: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.719883] usb usb1: Product: xHCI Host Controller
[    2.719886] usb usb1: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.719889] usb usb1: SerialNumber: 0000:0c:00.0
[    2.720080] hub 1-0:1.0: USB hub found
[    2.720113] hub 1-0:1.0: 12 ports detected
[    2.732845] usb usb2: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.732850] usb usb2: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.732885] usb usb2: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.732889] usb usb2: Product: xHCI Host Controller
[    2.732892] usb usb2: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.732895] usb usb2: SerialNumber: 0000:0c:00.0
[    2.733038] hub 2-0:1.0: USB hub found
[    2.733056] hub 2-0:1.0: 5 ports detected
[    2.738240] xhci_hcd 0000:70:00.0: xHCI Host Controller
[    2.738246] xhci_hcd 0000:70:00.0: new USB bus registered, assigned bus=
 number 3
[    2.740927] xhci_hcd 0000:70:00.0: hcc params 0x0200ef81 hci version 0x=
120 quirks 0x0000000200000010
[    2.741715] xhci_hcd 0000:70:00.0: xHCI Host Controller
[    2.741720] xhci_hcd 0000:70:00.0: new USB bus registered, assigned bus=
 number 4
[    2.741725] xhci_hcd 0000:70:00.0: Host supports USB 3.2 Enhanced Super=
Speed
[    2.741754] usb usb3: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.741790] usb usb3: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.741794] usb usb3: Product: xHCI Host Controller
[    2.741797] usb usb3: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.741801] usb usb3: SerialNumber: 0000:70:00.0
[    2.741948] hub 3-0:1.0: USB hub found
[    2.741963] hub 3-0:1.0: 2 ports detected
[    2.744351] usb usb4: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.744357] usb usb4: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.744392] usb usb4: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.744396] usb usb4: Product: xHCI Host Controller
[    2.744398] usb usb4: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.744402] usb usb4: SerialNumber: 0000:70:00.0
[    2.744537] hub 4-0:1.0: USB hub found
[    2.744555] hub 4-0:1.0: 2 ports detected
[    2.747134] xhci_hcd 0000:72:00.3: xHCI Host Controller
[    2.747140] xhci_hcd 0000:72:00.3: new USB bus registered, assigned bus=
 number 5
[    2.747523] xhci_hcd 0000:72:00.3: hcc params 0x0128ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.748035] xhci_hcd 0000:72:00.3: xHCI Host Controller
[    2.748040] xhci_hcd 0000:72:00.3: new USB bus registered, assigned bus=
 number 6
[    2.748045] xhci_hcd 0000:72:00.3: Host supports USB 3.1 Enhanced Super=
Speed
[    2.748062] usb usb5: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.748098] usb usb5: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.748102] usb usb5: Product: xHCI Host Controller
[    2.748104] usb usb5: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.748108] usb usb5: SerialNumber: 0000:72:00.3
[    2.748262] hub 5-0:1.0: USB hub found
[    2.748281] hub 5-0:1.0: 2 ports detected
[    2.750428] usb usb6: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.750432] usb usb6: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.750467] usb usb6: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.750471] usb usb6: Product: xHCI Host Controller
[    2.750473] usb usb6: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.750477] usb usb6: SerialNumber: 0000:72:00.3
[    2.750616] hub 6-0:1.0: USB hub found
[    2.750639] hub 6-0:1.0: 2 ports detected
[    2.753128] xhci_hcd 0000:72:00.4: xHCI Host Controller
[    2.753135] xhci_hcd 0000:72:00.4: new USB bus registered, assigned bus=
 number 7
[    2.753484] xhci_hcd 0000:72:00.4: USB0 root hub has no ports
[    2.753496] xhci_hcd 0000:72:00.4: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.753719] usb usb7: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.753754] usb usb7: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.753758] usb usb7: Product: xHCI Host Controller
[    2.753761] usb usb7: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.753764] usb usb7: SerialNumber: 0000:72:00.4
[    2.753906] hub 7-0:1.0: USB hub found
[    2.753925] hub 7-0:1.0: 1 port detected
[    2.755641] xhci_hcd 0000:74:00.3: xHCI Host Controller
[    2.755647] xhci_hcd 0000:74:00.3: new USB bus registered, assigned bus=
 number 8
[    2.756084] xhci_hcd 0000:74:00.3: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.756643] xhci_hcd 0000:74:00.3: xHCI Host Controller
[    2.756648] xhci_hcd 0000:74:00.3: new USB bus registered, assigned bus=
 number 9
[    2.756653] xhci_hcd 0000:74:00.3: Host supports USB 3.1 Enhanced Super=
Speed
[    2.756670] usb usb8: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.756708] usb usb8: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.756712] usb usb8: Product: xHCI Host Controller
[    2.756714] usb usb8: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.756718] usb usb8: SerialNumber: 0000:74:00.3
[    2.756859] hub 8-0:1.0: USB hub found
[    2.756877] hub 8-0:1.0: 1 port detected
[    2.758019] usb usb9: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.758024] usb usb9: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.758059] usb usb9: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.758062] usb usb9: Product: xHCI Host Controller
[    2.758065] usb usb9: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.758068] usb usb9: SerialNumber: 0000:74:00.3
[    2.758208] hub 9-0:1.0: USB hub found
[    2.758228] hub 9-0:1.0: 1 port detected
[    2.759722] xhci_hcd 0000:74:00.4: xHCI Host Controller
[    2.759728] xhci_hcd 0000:74:00.4: new USB bus registered, assigned bus=
 number 10
[    2.760086] xhci_hcd 0000:74:00.4: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.760637] xhci_hcd 0000:74:00.4: xHCI Host Controller
[    2.760642] xhci_hcd 0000:74:00.4: new USB bus registered, assigned bus=
 number 11
[    2.760646] xhci_hcd 0000:74:00.4: Host supports USB 3.1 Enhanced Super=
Speed
[    2.760662] usb usb10: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.760698] usb usb10: New USB device strings: Mfr=3D3, Product=3D2, Se=
rialNumber=3D1
[    2.760702] usb usb10: Product: xHCI Host Controller
[    2.760704] usb usb10: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.760708] usb usb10: SerialNumber: 0000:74:00.4
[    2.760842] clocksource: Watchdog remote CPU 4 read timed out
[    2.760894] hub 10-0:1.0: USB hub found
[    2.760917] hub 10-0:1.0: 1 port detected
[    2.762079] usb usb11: We don't know the algorithms for LPM for this ho=
st, disabling LPM.
[    2.762083] usb usb11: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.762119] usb usb11: New USB device strings: Mfr=3D3, Product=3D2, Se=
rialNumber=3D1
[    2.762122] usb usb11: Product: xHCI Host Controller
[    2.762125] usb usb11: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.762128] usb usb11: SerialNumber: 0000:74:00.4
[    2.762269] hub 11-0:1.0: USB hub found
[    2.762287] hub 11-0:1.0: 1 port detected
[    2.763761] usbcore: registered new interface driver usb-storage
[    2.763830] i8042: PNP: No PS/2 controller found.
[    2.763933] mousedev: PS/2 mouse device common for all mice
[    2.764500] rtc_cmos PNP0B00:00: RTC can wake from S4
[    2.764835] rtc_cmos PNP0B00:00: registered as rtc0
[    2.764872] rtc_cmos PNP0B00:00: setting system clock to 2026-12-03T19:=
20:27 UTC (1796325627)
[    2.764916] rtc_cmos PNP0B00:00: alarms up to one month, y3k, 114 bytes=
 nvram
[    2.764937] i2c_dev: i2c /dev entries driver
[    2.765509] ir_imon_decoder: IR iMON protocol handler initialized
[    2.765513] IR JVC protocol handler initialized
[    2.765515] IR MCE Keyboard/mouse protocol handler initialized
[    2.765518] IR NEC protocol handler initialized
[    2.765520] IR RC5(x/sz) protocol handler initialized
[    2.765523] IR RC6 protocol handler initialized
[    2.765525] IR RCMM protocol handler initialized
[    2.765527] IR SANYO protocol handler initialized
[    2.765530] IR Sharp protocol handler initialized
[    2.765532] IR Sony protocol handler initialized
[    2.765534] IR XMP protocol handler initialized
[    2.765543] device-mapper: uevent: version 1.0.3
[    2.765595] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised=
: dm-devel@lists.linux.dev
[    2.767196] ccp 0000:72:00.2: enabling device (0000 -> 0002)
[    2.768629] ccp 0000:72:00.2: tee enabled
[    2.768981] ccp 0000:72:00.2: psp enabled
[    2.769014] ccp_crypto: Cannot load: there are no available CCPs
[    2.769026] hid: raw HID events driver (C) Jiri Kosina
[    2.769145] usbcore: registered new interface driver usbhid
[    2.769148] usbhid: USB HID core driver
[    2.769320] usbcore: registered new interface driver snd-usb-audio
[    2.770135] IPVS: Registered protocols ()
[    2.770142] IPVS: Connection hash table configured (size=3D4096, memory=
=3D32Kbytes)
[    2.770175] IPVS: ipvs loaded.
[    2.770304] NET: Registered PF_PACKET protocol family
[    2.770320] 8021q: 802.1Q VLAN Support v1.8
[    2.770334] Key type dns_resolver registered
[    2.772858] x86/amd: Previous system reset reason [0x00080800]: softwar=
e wrote 0x6 to reset control register 0xCF9
[    2.772876] AGESA: AGESA!V9 ComboAm5PI 1.3.0.1e
[    2.772892] microcode: Current revision: 0x0a70520a
[    2.773195] IPI shorthand broadcast: enabled
[    2.787047] sched_clock: Marking stable (2780329489, 756932)->(27905845=
49, -9498128)
[    2.787644] registered taskstats version 1
[    2.787755] Loading compiled-in X.509 certificates
[    2.791396] cfg80211: Loading compiled-in X.509 certificates for regula=
tory database
[    2.793438] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[    2.793522] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db=
18c600'
[    2.800794] tsc: Refined TSC clocksource calibration: 4200.032 MHz
[    2.800809] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x3c=
8a7fbfbbf, max_idle_ns: 440795414358 ns
[    2.801824] clocksource: Switched to clocksource tsc
[    2.963817] ata1: SATA link down (SStatus 0 SControl 300)
[    3.011226] usb 5-2: new high-speed USB device number 2 using xhci_hcd
[    3.021057] usb 7-1: new high-speed USB device number 2 using xhci_hcd
[    3.071229] usb 1-6: new full-speed USB device number 2 using xhci_hcd
[    3.166962] usb 5-2: New USB device found: idVendor=3D0bda, idProduct=
=3D5411, bcdDevice=3D1.16
[    3.171493] usb 7-1: New USB device found: idVendor=3D05e3, idProduct=
=3D0608, bcdDevice=3D60.70
[    3.175531] usb 7-1: New USB device strings: Mfr=3D0, Product=3D1, Seri=
alNumber=3D0
[    3.175544] usb 7-1: Product: USB2.0 Hub
[    3.176389] usb 5-2: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.176397] usb 5-2: Product: USB2.1 Hub
[    3.176401] usb 5-2: Manufacturer: Generic
[    3.230830] hub 5-2:1.0: USB hub found
[    3.232379] hub 5-2:1.0: 4 ports detected
[    3.235112] hub 7-1:1.0: USB hub found
[    3.235620] hub 7-1:1.0: 4 ports detected
[    3.293167] usb 6-2: new SuperSpeed USB device number 2 using xhci_hcd
[    3.318800] usb 6-2: New USB device found: idVendor=3D0bda, idProduct=
=3D0411, bcdDevice=3D1.16
[    3.326817] usb 6-2: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.326830] usb 6-2: Product: USB3.2 Hub
[    3.326836] usb 6-2: Manufacturer: Generic
[    3.358488] hub 6-2:1.0: USB hub found
[    3.360121] hub 6-2:1.0: 4 ports detected
[    3.460803] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[    3.467362] ata2.00: ATA-8: ST2000LM003 HN-M201RAD, 2BC10001, max UDMA/=
133
[    3.467894] ata2.00: 3907029168 sectors, multi 16: LBA48 NCQ (depth 32)=
, AA
[    3.467905] ata2.00: Features: DIPM
[    3.474691] ata2.00: configured for UDMA/133
[    3.485850] scsi 1:0:0:0: Direct-Access     ATA      ST2000LM003 HN-M 0=
001 PQ: 0 ANSI: 5
[    3.486434] sd 1:0:0:0: [sda] 3907029168 512-byte logical blocks: (2.00=
 TB/1.82 TiB)
[    3.486444] sd 1:0:0:0: [sda] 4096-byte physical blocks
[    3.486462] sd 1:0:0:0: [sda] Write Protect is off
[    3.486468] sd 1:0:0:0: [sda] Mode Sense: 00 3a 00 00
[    3.486491] sd 1:0:0:0: [sda] Write cache: enabled, read cache: enabled=
, doesn't support DPO or FUA
[    3.486542] sd 1:0:0:0: [sda] Preferred minimum I/O size 4096 bytes
[    3.502067] usb 1-6: New USB device found: idVendor=3D048d, idProduct=
=3D5711, bcdDevice=3D0.03
[    3.531089] usb 7-1.2: new low-speed USB device number 3 using xhci_hcd
[    3.562189] usb 1-6: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.562202] usb 1-6: Product: GIGABYTE Device=20
[    3.562208] usb 1-6: Manufacturer: ITE Tech. Inc.
[    3.609059] hid-generic 0003:048D:5711.0001: hiddev96,hidraw0: USB HID =
v1.10 Device [ITE Tech. Inc. GIGABYTE Device ] on usb-0000:0c:00.0-6/input=
0
[    3.614832] hid-generic 0003:048D:5711.0002: hiddev97,hidraw1: USB HID =
v1.10 Device [ITE Tech. Inc. GIGABYTE Device ] on usb-0000:0c:00.0-6/input=
1
[    3.633120] usb 7-1.2: New USB device found: idVendor=3D04b4, idProduct=
=3D0033, bcdDevice=3D1.00
[    3.640215] usb 7-1.2: New USB device strings: Mfr=3D0, Product=3D0, Se=
rialNumber=3D0
[    3.690457] input: HID 04b4:0033 as /devices/pci0000:00/0000:00:08.1/00=
00:72:00.4/usb7/7-1/7-1.2/7-1.2:1.0/0003:04B4:0033.0003/input/input3
[    3.690834] hid-generic 0003:04B4:0033.0003: input,hidraw2: USB HID v1.=
00 Mouse [HID 04b4:0033] on usb-0000:72:00.4-1.2/input0
[    3.771092] usb 7-1.4: new low-speed USB device number 4 using xhci_hcd
[    3.804132] ata3: SATA link down (SStatus 0 SControl 300)
[    3.808766]  sda: sda2 sda4 sda6 sda8 sda10 sda16 sda17 sda18 sda19 sda=
20 sda21 sda22 sda23 sda24 sda25 sda26 sda27 sda28 sda29 sda30 sda31 sda32=
 sda33 sda34 sda35 sda36 sda37 sda38 sda39 sda40 sda41 sda42 sda43 sda44
[    3.810300] sd 1:0:0:0: [sda] Attached SCSI disk
[    3.820800] usb 1-9: new high-speed USB device number 3 using xhci_hcd
[    3.873115] usb 7-1.4: New USB device found: idVendor=3D046a, idProduct=
=3Dc098, bcdDevice=3D1.15
[    3.889260] usb 7-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    3.889278] usb 7-1.4: Product: CHERRY Corded Device
[    3.889285] usb 7-1.4: Manufacturer: Cherry GmbH
[    3.977617] input: Cherry GmbH CHERRY Corded Device as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.4/usb7/7-1/7-1.4/7-1.4:1.0/0003:046A:C098.0004=
/input/input4
[    4.031610] hid-generic 0003:046A:C098.0004: input,hidraw3: USB HID v1.=
11 Keyboard [Cherry GmbH CHERRY Corded Device] on usb-0000:72:00.4-1.4/inp=
ut0
[    4.039084] input: Cherry GmbH CHERRY Corded Device as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.4/usb7/7-1/7-1.4/7-1.4:1.1/0003:046A:C098.0005=
/input/input5
[    4.049001] usb 1-9: New USB device found: idVendor=3D0489, idProduct=
=3De124, bcdDevice=3D1.00
[    4.070226] usb 1-9: New USB device strings: Mfr=3D5, Product=3D6, Seri=
alNumber=3D7
[    4.070239] usb 1-9: Product: Wireless_Device
[    4.070244] usb 1-9: Manufacturer: MediaTek Inc.
[    4.070249] usb 1-9: SerialNumber: 000000000
[    4.090987] hid-generic 0003:046A:C098.0005: input,hidraw4: USB HID v1.=
11 Device [Cherry GmbH CHERRY Corded Device] on usb-0000:72:00.4-1.4/input=
1
[    4.132567] ata4: SATA link down (SStatus 0 SControl 300)
[    4.143488] clk: Disabling unused clocks
[    4.143506] PM: genpd: Disabling unused power domains
[    4.143516] ALSA device list:
[    4.143521]   No soundcards found.
[    4.143546] Warning: unable to open an initial console.
[    4.145112] Freeing unused decrypted memory: 2036K
[    4.147780] Freeing unused kernel image (initmem) memory: 20944K
[    4.147798] Write protecting the kernel read-only data: 43008k
[    4.149743] Freeing unused kernel image (text/rodata gap) memory: 1236K
[    4.149941] Freeing unused kernel image (rodata/data gap) memory: 152K
[    4.192585] x86/mm: Checked W+X mappings: passed, no W+X pages found.
[    4.192593] Run /init as init process
[    4.192597]   with arguments:
[    4.192598]     /init
[    4.192599]     dolvm
[    4.192601]   with environment:
[    4.192602]     HOME=3D/
[    4.192603]     TERM=3Dlinux
[    4.192604]     crypt_root=3DLABEL=3Ddt8-luks
[    4.544530] udevd[1225]: starting version 3.2.14
[    4.545387] udevd[1226]: starting eudev-3.2.14
[    4.670288] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[    4.670347] thunderbolt 0000:71:00.0: 0:1: hotplug: scanning
[    4.671111] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[    4.671523] thunderbolt 0000:71:00.0: current switch config:
[    4.671529] thunderbolt 0000:71:00.0:  USB4 Switch: 8087:b26 (Revision:=
 3, TB Version: 32)
[    4.671534] thunderbolt 0000:71:00.0:   Max Port Number: 19
[    4.671537] thunderbolt 0000:71:00.0:   Config:
[    4.671540] thunderbolt 0000:71:00.0:    Upstream Port Number: 1 Depth:=
 0 Route String: 0x0 Enabled: 0, PlugEventsDelay: 10ms
[    4.671544] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[    4.672796] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[    4.674449] thunderbolt 0000:71:00.0: initializing Switch at 0x1 (depth=
: 1, up port: 1)
[    4.674672] thunderbolt 0000:71:00.0: 1: link: USB4
[    4.674675] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[    4.676969] thunderbolt 0000:71:00.0: 1: credit allocation parameters:
[    4.676972] thunderbolt 0000:71:00.0: 1:  USB3: 14
[    4.676974] thunderbolt 0000:71:00.0: 1:  DP AUX: 1
[    4.676975] thunderbolt 0000:71:00.0: 1:  DP main: 18
[    4.676977] thunderbolt 0000:71:00.0: 1:  PCIe: 32
[    4.680139] thunderbolt 0000:71:00.0: 1: DROM version: 1
[    4.680549] thunderbolt 0000:71:00.0: 1: uid: 0x643a0900808732fc
[    4.681028] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[    4.681884] thunderbolt 0000:71:00.0:  Port 1: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.681888] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.681890] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.681892] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[    4.681894] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.682464] thunderbolt 0000:71:00.0:  Port 2: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.682472] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.682476] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.682478] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[    4.682481] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.684125] thunderbolt 0000:71:00.0:  Port 3: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.684130] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.684133] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.684135] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[    4.684138] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.685162] thunderbolt 0000:71:00.0:  Port 4: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.685166] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.685169] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.685171] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[    4.685172] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.685174] thunderbolt 0000:71:00.0: 1:5: disabled by eeprom
[    4.685176] thunderbolt 0000:71:00.0: 1:6: disabled by eeprom
[    4.685178] thunderbolt 0000:71:00.0: 1:7: disabled by eeprom
[    4.685180] thunderbolt 0000:71:00.0: 1:8: disabled by eeprom
[    4.685299] thunderbolt 0000:71:00.0:  Port 9: 8086:b26 (Revision: 3, T=
B Version: 1, Type: PCIe (0x100102))
[    4.685302] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.685304] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685305] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[    4.685307] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685414] thunderbolt 0000:71:00.0:  Port 10: 8086:b26 (Revision: 3, =
TB Version: 1, Type: PCIe (0x100101))
[    4.685417] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.685418] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685420] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[    4.685422] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685423] thunderbolt 0000:71:00.0: 1:11: disabled by eeprom
[    4.685425] thunderbolt 0000:71:00.0: 1:12: disabled by eeprom
[    4.685632] thunderbolt 0000:71:00.0:  Port 13: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[    4.685635] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[    4.685636] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685638] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.685640] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.685844] thunderbolt 0000:71:00.0:  Port 14: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[    4.685847] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[    4.685848] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.685850] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.685852] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.686174] thunderbolt 0000:71:00.0:  Port 15: 8086:b26 (Revision: 1, =
TB Version: 1, Type: Inactive (0x0))
[    4.686177] thunderbolt 0000:71:00.0:   Max hop id (in/out): 0/0
[    4.686179] thunderbolt 0000:71:00.0:   Max counters: 0
[    4.686180] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    4.686182] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    4.686284] thunderbolt 0000:71:00.0:  Port 16: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200102))
[    4.686287] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.686288] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.686290] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.686292] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.686397] thunderbolt 0000:71:00.0:  Port 17: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.686400] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.686401] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.686403] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.686405] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.686510] thunderbolt 0000:71:00.0:  Port 18: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.686513] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.686514] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.686516] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.686518] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.686623] thunderbolt 0000:71:00.0:  Port 19: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.686625] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.686627] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.686629] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.686630] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.686632] thunderbolt 0000:71:00.0: 1: running quirk_dp_credit_alloca=
tion
[    4.686737] thunderbolt 0000:71:00.0: 1: current link speed 20.0 Gb/s
[    4.686739] thunderbolt 0000:71:00.0: 1: current link width symmetric, =
single lane
[    4.686989] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 174
[    4.687041] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[    4.689559] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[    4.689661] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[    4.690789] thunderbolt 0-1: new device found, vendor=3D0xd4 device=3D0=
xc052
[    4.690792] thunderbolt 0-1: DELL U3225QE
[    4.690908] thunderbolt 0000:71:00.0: 1: NVM version 44.83
[    4.691328] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[    4.692742] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[    4.693270] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[    4.694403] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 174
[    4.694460] thunderbolt 0000:71:00.0: 1:1: total credits changed 60 -> =
120
[    4.694515] thunderbolt 0000:71:00.0: 1:2: total credits changed 60 -> =
0
[    4.694633] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[    4.696577] thunderbolt 0000:71:00.0: 0:1: reading NVM authentication s=
tatus of retimers
[    4.901221] thunderbolt 0000:71:00.0: 0:1: disabling sideband transacti=
ons
[    5.005173] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[    5.005176] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[    5.005180] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[    5.005261] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x7b2c000=
0
[    5.005265] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000bd39=
d
[    5.005267] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x03e8000=
0
[    5.005618] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0xb=
d39d7b2c
[    5.006503] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[    5.008286] thunderbolt 0000:71:00.0: 1:1: reading NVM authentication s=
tatus of retimers
[    5.102339] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[    5.213264] thunderbolt 0000:71:00.0: 1:1: disabling sideband transacti=
ons
[    5.315963] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.316095] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.316150] thunderbolt 0000:71:00.0: 1:16: available bandwidth for new=
 USB3 tunnel 36000/36000 Mb/s
[    5.316282] thunderbolt 0000:71:00.0: 1:16: maximum required bandwidth =
for USB3 tunnel 9000 Mb/s
[    5.316289] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[    5.316293] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[    5.316794] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[    5.317228] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[    5.317385] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[    5.317388] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[    5.317391] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[    5.317394] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[    5.317397] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[    5.317400] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.317603] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.317605] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[    5.317607] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[    5.317609] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.317611] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.317613] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.317670] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[    5.317672] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[    5.317774] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[    5.317776] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[    5.317779] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[    5.317781] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[    5.317783] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.317785] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.318013] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[    5.318015] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[    5.318017] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[    5.318019] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.318021] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.318023] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.318120] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[    5.318320] thunderbolt 0000:71:00.0: 1:3: is unplugged (state: 7)
[    5.318419] thunderbolt 0000:71:00.0: 1:13: DP adapter HPD set, queuing=
 hotplug
[    5.318475] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[    5.318479] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[    5.318483] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[    5.318487] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[    5.318546] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[    5.318548] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[    5.318624] thunderbolt 0000:71:00.0: 0:10: DP IN available
[    5.318681] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[    5.319101] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[    5.319104] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[    5.319717] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[    5.320315] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[    5.320587] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.320645] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[    5.320791] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.320872] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[    5.320962] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[    5.320975] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[    5.321454] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[    5.321462] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[    5.321655] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[    5.321662] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[    5.321916] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[    5.321922] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[    5.321926] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[    5.321930] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[    5.321933] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[    5.321937] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.322151] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.322154] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[    5.322158] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[    5.322161] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.322164] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[    5.322168] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.322236] thunderbolt 0000:71:00.0: Video path activation complete
[    5.322238] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[    5.322392] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[    5.322394] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[    5.322396] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[    5.322398] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[    5.322400] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.322402] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.322605] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.322608] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[    5.322610] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[    5.322612] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.322614] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.322616] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.322676] thunderbolt 0000:71:00.0: AUX TX path activation complete
[    5.322678] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[    5.322784] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[    5.322786] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[    5.322788] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[    5.322790] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[    5.322792] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.322794] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.323005] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[    5.323007] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[    5.323009] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[    5.323011] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.323013] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.323015] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.323113] thunderbolt 0000:71:00.0: AUX RX path activation complete
[    5.323501] thunderbolt 0000:71:00.0: 0:11: DP IN available
[    5.323560] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[    5.323562] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[    5.348743] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[    5.421573] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[    5.421587] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[    5.421593] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[    5.422227] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[    5.422911] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[    5.422916] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[    5.422920] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[    5.423531] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.424129] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.425508] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.425932] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[    5.426719] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.428104] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.429409] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.430805] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.432015] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.433331] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.434542] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.435759] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.437182] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.438585] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.439906] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.441122] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.442511] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.443814] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.445024] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.446412] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.447624] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.448932] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.450143] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.451365] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.452587] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.453992] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.455385] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.456706] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.458020] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.459417] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.460721] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.462022] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.463230] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.464533] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.464537] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[    5.464542] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[    5.465167] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[    5.465900] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[    5.466623] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[    5.481077] usb 3-1: new high-speed USB device number 2 using xhci_hcd
[    5.501637] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[    5.501646] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[    5.501879] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[    5.501885] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[    5.502121] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.502431] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[    5.502499] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.502525] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 1e c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[    5.502777] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[    5.502780] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/10080 Mb/s
[    5.503127] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[    5.503394] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[    5.503730] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[    5.503823] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[    5.503827] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[    5.503830] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[    5.503907] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[    5.503909] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[    5.504462] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[    5.505237] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[    5.506039] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[    5.506043] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[    5.506851] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[    5.507584] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[    5.508208] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[    5.508806] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[    5.509668] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[    5.509672] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[    5.509676] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[    5.509679] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[    5.510271] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[    5.510946] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[    5.511551] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[    5.512246] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[    5.513055] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[    5.513648] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[    5.514241] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[    5.514936] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[    5.515524] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[    5.516116] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[    5.516426] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[    5.516430] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[    5.516767] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[    5.517355] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[    5.517360] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[    5.552670] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.552678] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.552684] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.552689] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.552694] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.552698] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.552707] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[    5.552711] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[    5.553313] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[    5.554063] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[    5.554874] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[    5.554878] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[    5.554882] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[    5.554886] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[    5.554889] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[    5.554894] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[    5.554899] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D000000007d42a3ba is now Connected prev_sink=3D000000000=
0000000 edid same=3D0
[    5.555854] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.555859] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.559856] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[    5.561987] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[    5.562761] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.562765] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[    5.563662] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.563667] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[    5.564181] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.564960] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.565781] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[    5.566464] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[    5.570178] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[    5.570483] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[    5.570960] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[    5.571445] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 1e
[    5.577410] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[    5.611411] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[    5.614907] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[    5.632241] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[    5.634368] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[    5.650819] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[    5.651145] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.671984] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[    5.672001] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR3x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[    5.674155] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[    5.674764] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.674773] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.675252] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D1
[    5.675259] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
0000007d42a3ba
[    5.675273] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.675281] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.675286] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.675291] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.675296] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.675301] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.675922] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[    5.675928] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.675933] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.675938] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.675942] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.675947] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.675951] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.675957] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[    5.675961] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[    5.675965] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[    5.675969] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[    5.675980] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[    5.676008] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[    5.676019] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[    5.676025] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[    5.676029] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[    5.676033] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[    5.676037] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[    5.676040] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[    5.676043] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[    5.676047] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from disconnected to connected
[    5.676234] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.676239] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.676244] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.676248] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.676253] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.676258] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.676263] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[    5.676267] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[    5.676270] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[    5.676301] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.676325] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.676511] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.676522] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.676526] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.676624] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.676635] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.676638] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.676750] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.676763] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.676766] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.676856] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.676866] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.676955] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.676965] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.677053] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.677151] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677161] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.677248] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677257] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.677346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677355] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.677444] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677454] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.677541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677551] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.677653] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677664] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[    5.677751] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[    5.677848] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677859] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[    5.677937] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.677945] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678022] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678030] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678117] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678129] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678200] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678207] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678280] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678287] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678360] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678367] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678449] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678523] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678530] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678604] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678683] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678690] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678775] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678783] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.678883] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678895] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[    5.678984] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.678995] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[    5.679081] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679093] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[    5.679179] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679191] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[    5.679276] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679288] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[    5.679374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679385] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[    5.679470] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679482] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[    5.679553] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679559] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.679629] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679635] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.679707] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679714] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.679798] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679810] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[    5.679895] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.679906] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[    5.679991] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680002] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[    5.680087] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680098] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[    5.680169] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680176] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[    5.680246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680252] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[    5.680321] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680327] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[    5.680412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680423] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.680492] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680498] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.680568] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680574] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.680643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680649] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.680733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.680745] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[    5.680831] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[    5.680835] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[    5.680840] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[    5.680844] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[    5.680848] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[    5.680852] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.680856] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.680860] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[    5.680864] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.680868] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.680872] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[    5.680876] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[    5.680880] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[    5.680884] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[    5.680888] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[    5.680892] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[    5.680896] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[    5.680900] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[    5.680903] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[    5.680907] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[    5.680911] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[    5.680915] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[    5.680919] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[    5.680923] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[    5.680927] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[    5.680931] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[    5.680935] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[    5.680939] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[    5.680943] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[    5.680947] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[    5.680951] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[    5.680955] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[    5.680959] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[    5.680963] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[    5.680967] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[    5.680971] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[    5.680975] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[    5.680979] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[    5.680982] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[    5.680986] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[    5.680990] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[    5.680994] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[    5.680998] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[    5.681002] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[    5.681006] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[    5.681010] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.681014] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.681018] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.681022] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[    5.681026] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[    5.681030] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[    5.681033] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[    5.681036] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[    5.681040] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[    5.681043] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[    5.681046] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[    5.681050] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[    5.681053] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[    5.681057] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[    5.681060] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[    5.681064] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[    5.681067] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[    5.681070] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[    5.681074] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[    5.681077] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[    5.681082] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[    5.681086] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[    5.681090] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 16384x16384 config
[    5.681094] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[    5.681101] amdgpu 0000:72:00.0: [drm:__drm_fb_helper_initial_config_an=
d_unlock] test CRTC 0 primary plane
[    5.681106] amdgpu 0000:72:00.0: [drm:drm_fbdev_ttm_driver_fbdev_probe]=
 surface width(3840), height(2160) and bpp(32)
[    5.681167] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:500]
[    5.682788] fbcon: amdgpudrmfb (fb0) is primary device
[    5.683003] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.683029] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.683233] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.683246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[    5.683282] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000aac7291b
[    5.683352] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683358] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683363] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683374] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683379] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683384] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683388] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683393] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.683398] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.685801] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[    5.685820] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
0000c7dd911e: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[    5.685827] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[    5.685831] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[    5.685833] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[    5.685835] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[    5.686017] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[    5.686048] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[    5.686055] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[    5.686060] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[    5.686064] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[    5.686102] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[    5.686108] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[    5.686129] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[    5.686132] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[    5.686153] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[    5.686156] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[    5.686177] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[    5.686180] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[    5.686461] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[    5.686469] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[    5.686477] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[    5.687078] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.687088] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.687571] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(0000000016639d4d) mode(1)
[    5.701542] usb 3-1: New USB device found: idVendor=3D1d5c, idProduct=
=3D5801, bcdDevice=3D1.01
[    5.702068] usb 3-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    5.702072] usb 3-1: Product: USB2.0 Hub
[    5.702075] usb 3-1: Manufacturer: Fresco Logic, Inc.
[    5.703274] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[    5.704189] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[    5.705171] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[    5.705769] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[    5.708749] hub 3-1:1.0: USB hub found
[    5.708850] hub 3-1:1.0: 6 ports detected
[    5.709059] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[    5.711066] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[    5.711732] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[    5.711735] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[    5.712337] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.712341] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[    5.712941] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.712944] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[    5.713251] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.714023] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.714723] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[    5.715318] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[    5.718217] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[    5.718525] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[    5.718839] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[    5.723531] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[    5.755562] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[    5.759256] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[    5.776313] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[    5.779055] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[    5.796044] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[    5.796559] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.811721] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[    5.811734] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[    5.811750] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[    5.812263] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[    5.812565] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[    5.812571] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[    5.813501] [drm:mod_hdcp_add_display] [Link 0] > HDCP_INITIALIZED
[    5.813566] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[    5.813570] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[    5.813573] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[    5.813578] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[    5.813581] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[    5.813618] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[    5.813800] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[    5.813808] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[    5.813813] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[    5.813816] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[    5.813819] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[    5.813822] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[    5.813825] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[    5.814919] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[    5.820785] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[    5.820789] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[    5.820792] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[    5.820796] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[    5.820800] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[    5.821521] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[    5.821534] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[    5.832976] usb 4-1: new SuperSpeed Plus Gen 2x1 USB device number 2 us=
ing xhci_hcd
[    5.837773] Console: switching to colour frame buffer device 240x67
[    5.837825] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[    5.837879] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837882] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837884] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837890] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837895] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837897] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837899] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837901] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.837928] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[    5.837931] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[    5.837934] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[    5.837937] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[    5.837939] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[    5.837943] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[    5.837948] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[    5.853035] usb 4-1: New USB device found: idVendor=3D8087, idProduct=
=3D0b40, bcdDevice=3D12.34
[    5.854498] usb 4-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    5.854500] usb 4-1: Product: USB3.0 Hub
[    5.854503] usb 4-1: Manufacturer: Intel Corporation.
[    5.861092] hub 4-1:1.0: USB hub found
[    5.861491] hub 4-1:1.0: 4 ports detected
[    5.892948] amdgpu 0000:72:00.0: [drm] fb0: amdgpudrmfb frame buffer de=
vice
[    5.892952] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[    6.261460] usb 3-1.4: new high-speed USB device number 3 using xhci_hc=
d
[    6.343252] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    6.361480] usb 3-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D4206, bcdDevice=3D6.25
[    6.362183] usb 3-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    6.362188] usb 3-1.4: Product: USB4206 Smart Hub
[    6.362192] usb 3-1.4: Manufacturer: Microchip
[    6.368097] hub 3-1.4:1.0: USB hub found
[    6.368210] hub 3-1.4:1.0: 5 ports detected
[    6.671060] usb 3-1.4.1: new high-speed USB device number 4 using xhci_=
hcd
[    6.773741] usb 3-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D4252, bcdDevice=3D2.33
[    6.777057] usb 3-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    6.777061] usb 3-1.4.1: Product: USB4206 Smart Hub
[    6.777063] usb 3-1.4.1: Manufacturer: Microchip
[    6.783248] hub 3-1.4.1:1.0: USB hub found
[    6.783383] hub 3-1.4.1:1.0: 5 ports detected
[    7.562183] usb 4-1.4: new SuperSpeed Plus Gen 2x1 USB device number 3 =
using xhci_hcd
[    7.584344] usb 4-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D7206, bcdDevice=3D6.25
[    7.586046] usb 4-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    7.586054] usb 4-1.4: Product: USB7206 Smart Hub
[    7.586057] usb 4-1.4: Manufacturer: Microchip
[    7.593439] hub 4-1.4:1.0: USB hub found
[    7.593795] hub 4-1.4:1.0: 4 ports detected
[    7.661039] usb 3-1.4.1.5: new high-speed USB device number 6 using xhc=
i_hcd
[    7.765055] usb 3-1.4.1.5: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[    7.770335] usb 3-1.4.1.5: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[    7.770343] usb 3-1.4.1.5: Product: USB2 Controller Hub
[    7.770346] usb 3-1.4.1.5: Manufacturer: Microchip Tech
[    7.841047] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[    7.841068] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[    7.841072] usb 3-1.4.3: new high-speed USB device number 7 using xhci_=
hcd
[    7.944092] usb 3-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D4216, bcdDevice=3D2.43
[    7.948283] usb 3-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    7.948286] usb 3-1.4.3: Product: USB4216 Smart Hub
[    7.948289] usb 3-1.4.3: Manufacturer: Microchip
[    7.956759] hub 3-1.4.3:1.0: USB hub found
[    7.956840] hub 3-1.4.3:1.0: 4 ports detected
[    8.032366] usb 4-1.4.1: new SuperSpeed Plus Gen 2x1 USB device number =
4 using xhci_hcd
[    8.053611] usb 4-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D7252, bcdDevice=3D2.33
[    8.055580] usb 4-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    8.055587] usb 4-1.4.1: Product: USB7206 Smart Hub
[    8.055591] usb 4-1.4.1: Manufacturer: Microchip
[    8.064930] hub 4-1.4.1:1.0: USB hub found
[    8.065341] hub 4-1.4.1:1.0: 4 ports detected
[    8.141043] usb 3-1.4.5: new high-speed USB device number 8 using xhci_=
hcd
[    8.173752] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    8.241520] usb 3-1.4.5: New USB device found: idVendor=3D0424, idProdu=
ct=3D7260, bcdDevice=3D6.25
[    8.243568] usb 3-1.4.5: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    8.243572] usb 3-1.4.5: Product: USB2 Controller Hub
[    8.243575] usb 3-1.4.5: Manufacturer: Microchip Tech
[    8.261186] hid-generic 0003:0424:7260.0006: hiddev98,hidraw5: USB HID =
v1.10 Device [Microchip Tech USB2 Controller Hub] on usb-0000:70:00.0-1.4.=
5/input1
[    8.322329] usb 4-1.4.2: new SuperSpeed USB device number 5 using xhci_=
hcd
[    8.343859] usb 4-1.4.2: New USB device found: idVendor=3D0bda, idProdu=
ct=3D8156, bcdDevice=3D31.10
[    8.345089] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 2 interface 0 altsetting 0 ep 0x83: setting to 16
[    8.345573] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 3 interface 0 altsetting 0 ep 0x83: setting to 16
[    8.346571] usb 4-1.4.2: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D6
[    8.346575] usb 4-1.4.2: Product: USB 10/100/1G/2.5G LAN
[    8.346578] usb 4-1.4.2: Manufacturer: Realtek
[    8.346581] usb 4-1.4.2: SerialNumber: 0113000001
[    8.452643] usb 4-1.4.3: new SuperSpeed Plus Gen 2x1 USB device number =
6 using xhci_hcd
[    8.473086] usb 4-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D7216, bcdDevice=3D2.43
[    8.474326] usb 4-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    8.474329] usb 4-1.4.3: Product: USB7216 Smart Hub
[    8.474332] usb 4-1.4.3: Manufacturer: Microchip
[    8.484618] hub 4-1.4.3:1.0: USB hub found
[    8.485079] hub 4-1.4.3:1.0: 3 ports detected
[    8.592674] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    8.671061] usb 3-1.4.3.4: new high-speed USB device number 9 using xhc=
i_hcd
[    8.785988] usb 3-1.4.3.4: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[    8.793217] usb 3-1.4.3.4: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[    8.793222] usb 3-1.4.3.4: Product: USB2 Controller Hub
[    8.793225] usb 3-1.4.3.4: Manufacturer: Microchip Tech
[   25.160562] PM: Image not found (code -22)
[   25.191887] XFS (dm-3): Mounting V5 Filesystem 2dde3c3b-d250-4709-a1fd-=
a1fc7da7be51
[   25.199873] XFS (dm-3): Ending clean mount
[   26.523347] ACPI Warning: SystemIO range 0x0000000000000B00-0x000000000=
0000B08 conflicts with OpRegion 0x0000000000000B00-0x0000000000000B0F (\GS=
A1.SMBI) (20260408/utaddress-204)
[   26.523357] ACPI: OSL: Resource conflict; ACPI support missing from dri=
ver?
[   26.544313] r8169 0000:05:00.0 enp5s0: renamed from eth0
[   26.546144] mt7925e 0000:06:00.0: enabling device (0000 -> 0002)
[   26.549339] mt7925e 0000:06:00.0: ASIC revision: 79250000
[   26.549798] snd_hda_intel 0000:72:00.1: enabling device (0000 -> 0002)
[   26.551939] snd_hda_intel 0000:72:00.6: enabling device (0000 -> 0002)
[   26.561588] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   26.561715] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561720] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561723] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561730] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561733] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561736] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561740] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561743] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561746] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   26.561768] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   26.561771] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   26.561774] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   26.561777] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   26.561780] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   26.561783] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   26.569343] snd_hda_intel 0000:72:00.1: bound 0000:72:00.0 (ops 0xfffff=
fff82bd4740)
[   26.569905] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[   26.569926] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[   26.569932] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[   26.569937] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[   26.572502] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   26.575489] input: HD-Audio Generic HDMI/DP,pcm=3D3 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input6
[   26.575702] input: HD-Audio Generic HDMI/DP,pcm=3D7 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input7
[   26.575862] input: HD-Audio Generic HDMI/DP,pcm=3D8 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input8
[   26.575963] input: HD-Audio Generic HDMI/DP,pcm=3D9 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input9
[   26.577323] amdxdna 0000:73:00.1: [drm] Load firmware amdnpu/1502_00/np=
u_7.sbin
[   26.577342] amdxdna 0000:73:00.1: enabling device (0000 -> 0002)
[   26.583717] usbcore: registered new device driver r8152-cfgselector
[   26.587180] amdxdna 0000:73:00.1: [drm:aiem_psp_create [amdxdna]] no ce=
rt fw
[   26.590890] snd_hda_codec_alc882 hdaudioC1D0: autoconfig for ALC1220: l=
ine_outs=3D1 (0x14/0x0/0x0/0x0/0x0) type:line
[   26.590896] snd_hda_codec_alc882 hdaudioC1D0:    speaker_outs=3D0 (0x0/=
0x0/0x0/0x0/0x0)
[   26.590899] snd_hda_codec_alc882 hdaudioC1D0:    hp_outs=3D1 (0x1b/0x0/=
0x0/0x0/0x0)
[   26.590901] snd_hda_codec_alc882 hdaudioC1D0:    mono: mono_out=3D0x0
[   26.590903] snd_hda_codec_alc882 hdaudioC1D0:    dig-out=3D0x1e/0x0
[   26.590905] snd_hda_codec_alc882 hdaudioC1D0:    inputs:
[   26.590907] snd_hda_codec_alc882 hdaudioC1D0:      Rear Mic=3D0x18
[   26.590910] snd_hda_codec_alc882 hdaudioC1D0:      Front Mic=3D0x19
[   26.609430] input: HD-Audio Generic Rear Mic as /devices/pci0000:00/000=
0:00:08.1/0000:72:00.6/sound/card1/input10
[   26.609493] input: HD-Audio Generic Front Mic as /devices/pci0000:00/00=
00:00:08.1/0000:72:00.6/sound/card1/input11
[   26.609549] input: HD-Audio Generic Line Out as /devices/pci0000:00/000=
0:00:08.1/0000:72:00.6/sound/card1/input12
[   26.609606] input: HD-Audio Generic Front Headphone as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.6/sound/card1/input13
[   26.619159] Bluetooth: Core ver 2.22
[   26.619176] NET: Registered PF_BLUETOOTH protocol family
[   26.619178] Bluetooth: HCI device and connection manager initialized
[   26.619181] Bluetooth: HCI socket layer initialized
[   26.619183] Bluetooth: L2CAP socket layer initialized
[   26.619187] Bluetooth: SCO socket layer initialized
[   26.623572] mt7925e 0000:06:00.0: Loading firmware patch: mediatek/mt79=
25/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
[   26.623894] mt7925e 0000:06:00.0: HW/SW Version: 0x8a108a10, Build Time=
: 20261016232915a
[   26.624001] btusb 1-9:1.2: failed to enumerate endpoints
[   26.624029] usbcore: registered new interface driver btusb
[   26.636263] Bluetooth: hci0: Loading BT firmware: mediatek/mt7925/BT_RA=
M_CODE_MT7925_1_1_hdr.bin
[   26.636268] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build T=
ime: 20261016233221
[   26.661434] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[   26.661470] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[   26.661497] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[   26.661522] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[   26.661547] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[   26.661572] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[   26.661597] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[   26.661622] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[   26.661647] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[   26.661672] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[   26.661698] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[   26.662050] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[   26.700899] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[   26.701047] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[   26.701130] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x105520000 size 0x2000
[   26.701159] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x105522000 size 0x2000
[   26.701185] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x105524000 size 0x2000
[   26.701211] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x105526000 size 0x2000
[   26.701236] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[   26.701361] [drm] Initialized amdxdna_accel_driver 0.10.0 for 0000:73:0=
0.1 on minor 0
[   26.704980] r8152-cfgselector 4-1.4.2: reset SuperSpeed USB device numb=
er 5 using xhci_hcd
[   26.842268] usbcore: registered new interface driver r8152
[   26.902373] r8152 4-1.4.2:1.0 enp112s0u1u4u2: renamed from eth0
[   26.962770] mt7925e 0000:06:00.0: WM Firmware Version: ____000000, Buil=
d Time: 20261016233029
[   27.591255] mt7925e 0000:06:00.0 wlp6s0: renamed from wlan0
[   27.982241] Adding 67108860k swap on /dev/mapper/vg08-dt8--swap.  Prior=
ity:-1 extents:1 across:67108860k SS
[   28.021126] XFS (dm-4): Mounting V5 Filesystem 2b1e7db6-c6c2-470d-9b1a-=
54ead199e432
[   28.028914] XFS (dm-4): Ending clean mount
[   28.031977] XFS (dm-5): Mounting V5 Filesystem 9369d250-8672-4de2-8555-=
cfd26954c434
[   28.038522] XFS (dm-5): Ending clean mount
[   28.263366] elogind-daemon[2897]: New seat seat0.
[   28.267405] elogind-daemon[2897]: Watching system buttons on /dev/input=
/event4 (Cherry GmbH CHERRY Corded Device)
[   28.270415] elogind-daemon[2897]: Watching system buttons on /dev/input=
/event1 (Power Button)
[   28.270434] elogind-daemon[2897]: Watching system buttons on /dev/input=
/event0 (Power Button)
[   28.477864] Bluetooth: hci0: Device setup in 1810391 usecs
[   28.477868] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection =
command is advertised, but not supported.
[   28.644947] Bluetooth: hci0: AOSP extensions version v1.00
[   28.644952] Bluetooth: hci0: AOSP quality report is supported
[   28.666233] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   28.666236] Bluetooth: BNEP filters: protocol multicast
[   28.666240] Bluetooth: BNEP socket layer initialized
[   28.667553] Bluetooth: MGMT ver 1.23
[   28.720056] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[   28.720172] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[   28.720311] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[   28.720314] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[   28.720318] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   28.720321] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[   28.720324] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   28.720327] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   28.720493] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   28.720497] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[   28.720500] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[   28.720503] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   28.720506] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   28.720509] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   28.720557] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[   28.720560] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[   28.720641] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[   28.720644] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[   28.720647] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[   28.720651] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[   28.720653] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   28.720656] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   28.720854] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   28.720861] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[   28.720865] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   28.720868] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   28.720871] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   28.720874] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   28.720961] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[   29.250797] r8169 0000:05:00.0 enp5s0: PHY [r8169-0-500:00] driver [Rea=
ltek Internal NBASE-T PHY] (irq=3DMAC)
[   29.786613] pcieport 0000:0f:00.0: pciehp: Slot(0): Card present
[   29.786619] pcieport 0000:0f:00.0: pciehp: Slot(0): Link Up
[   29.921111] pci 0000:10:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Upstream Port
[   29.921161] pci 0000:10:00.0: PCI bridge to [bus 00]
[   29.921176] pci 0000:10:00.0:   bridge window [io  0x0000-0x0fff]
[   29.921183] pci 0000:10:00.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   29.921202] pci 0000:10:00.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   29.921224] pci 0000:10:00.0: enabling Extended Tags
[   29.921430] pci 0000:10:00.0: supports D1 D2
[   29.921433] pci 0000:10:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[   29.934286] pci 0000:10:00.0: 2.000 Gb/s available PCIe bandwidth, limi=
ted by 2.5 GT/s PCIe x1 link at 0000:0f:00.0 (capable of 8.000 Gb/s with 2=
.5 GT/s PCIe x4 link)
[   29.934459] pci 0000:10:00.0: Adding to iommu group 26
[   29.934509] pcieport 0000:0f:00.0: ASPM: current common clock configura=
tion is inconsistent, reconfiguring
[   29.951041] pci 0000:10:00.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   29.951295] pci 0000:11:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   29.951342] pci 0000:11:00.0: PCI bridge to [bus 00]
[   29.951356] pci 0000:11:00.0:   bridge window [io  0x0000-0x0fff]
[   29.951363] pci 0000:11:00.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   29.951382] pci 0000:11:00.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   29.951408] pci 0000:11:00.0: enabling Extended Tags
[   29.951618] pci 0000:11:00.0: supports D1 D2
[   29.951621] pci 0000:11:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[   29.951970] pci 0000:11:00.0: Adding to iommu group 26
[   29.952110] pci 0000:11:01.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   29.952155] pci 0000:11:01.0: PCI bridge to [bus 00]
[   29.952167] pci 0000:11:01.0:   bridge window [io  0x0000-0x0fff]
[   29.952172] pci 0000:11:01.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   29.952191] pci 0000:11:01.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   29.952214] pci 0000:11:01.0: enabling Extended Tags
[   29.952403] pci 0000:11:01.0: supports D1 D2
[   29.952405] pci 0000:11:01.0: PME# supported from D0 D1 D2 D3hot D3cold
[   29.952737] pci 0000:11:01.0: Adding to iommu group 26
[   29.952877] pci 0000:11:02.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   29.952924] pci 0000:11:02.0: PCI bridge to [bus 00]
[   29.952935] pci 0000:11:02.0:   bridge window [io  0x0000-0x0fff]
[   29.952941] pci 0000:11:02.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   29.952959] pci 0000:11:02.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   29.952982] pci 0000:11:02.0: enabling Extended Tags
[   29.953171] pci 0000:11:02.0: supports D1 D2
[   29.953173] pci 0000:11:02.0: PME# supported from D0 D1 D2 D3hot D3cold
[   29.953497] pci 0000:11:02.0: Adding to iommu group 26
[   29.953644] pci 0000:11:03.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   29.953689] pci 0000:11:03.0: PCI bridge to [bus 00]
[   29.953702] pci 0000:11:03.0:   bridge window [io  0x0000-0x0fff]
[   29.953707] pci 0000:11:03.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   29.953725] pci 0000:11:03.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   29.953749] pci 0000:11:03.0: enabling Extended Tags
[   29.953942] pci 0000:11:03.0: supports D1 D2
[   29.953945] pci 0000:11:03.0: PME# supported from D0 D1 D2 D3hot D3cold
[   29.954269] pci 0000:11:03.0: Adding to iommu group 26
[   29.954409] pci 0000:11:04.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   29.954456] pci 0000:11:04.0: PCI bridge to [bus 00]
[   29.954467] pci 0000:11:04.0:   bridge window [io  0x0000-0x0fff]
[   29.954472] pci 0000:11:04.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   29.954491] pci 0000:11:04.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   29.954514] pci 0000:11:04.0: enabling Extended Tags
[   29.954712] pci 0000:11:04.0: supports D1 D2
[   29.954715] pci 0000:11:04.0: PME# supported from D0 D1 D2 D3hot D3cold
[   29.955044] pci 0000:11:04.0: Adding to iommu group 26
[   29.955139] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   29.955162] pci 0000:11:00.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   29.955175] pci 0000:11:01.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   29.955187] pci 0000:11:02.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   29.955200] pci 0000:11:03.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   29.955213] pci 0000:11:04.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   29.955318] pci 0000:11:00.0: PCI bridge to [bus 12-3f]
[   29.955339] pci_bus 0000:12: busn_res: [bus 12-3f] end is updated to 12
[   29.955464] pci 0000:11:01.0: PCI bridge to [bus 13-3f]
[   29.955485] pci_bus 0000:13: busn_res: [bus 13-3f] end is updated to 21
[   29.955648] pci 0000:11:02.0: PCI bridge to [bus 22-3f]
[   29.955668] pci_bus 0000:22: busn_res: [bus 22-3f] end is updated to 30
[   29.955773] pci 0000:11:03.0: PCI bridge to [bus 31-3f]
[   29.955793] pci_bus 0000:31: busn_res: [bus 31-3f] end is updated to 3e
[   29.955906] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   29.955926] pci_bus 0000:3f: busn_res: [bus 3f] end is updated to 3f
[   29.955934] pci_bus 0000:11: busn_res: [bus 11-3f] end is updated to 3f
[   29.955942] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref] to [bus 12] (unused)
[   29.955945] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff] to [bus 12] (unused)
[   29.955948] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 13-21] add_size 200000 add_align 100000
[   29.955950] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 13-21] add_size 200000 add_align 100000
[   29.955953] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 22-30] add_size 200000 add_align 100000
[   29.955956] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 22-30] add_size 200000 add_align 100000
[   29.955958] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 31-3e] add_size 200000 add_align 100000
[   29.955960] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 31-3e] add_size 200000 add_align 100000
[   29.955963] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref] to [bus 3f] (unused)
[   29.955965] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff] to [bus 3f] (unused)
[   29.955971] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 11-3f] add_size 600000 add_align 100000
[   29.955976] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 11-3f] add_size 600000 add_align 100000
[   29.955984] pci 0000:10:00.0: bridge window [mem 0xc4000000-0xdbffffff]=
: assigned
[   29.955987] pci 0000:10:00.0: bridge window [mem 0xd800000000-0xf7fffff=
fff 64bit pref]: assigned
[   29.955989] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   29.955991] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   29.955994] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   29.955996] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   29.956002] pci 0000:11:01.0: bridge window [mem 0xc4000000-0xcbefffff]=
: assigned
[   29.956004] pci 0000:11:01.0: bridge window [mem 0xd800000000-0xe2aa9ff=
fff 64bit pref]: assigned
[   29.956007] pci 0000:11:02.0: bridge window [mem 0xcbf00000-0xd3dfffff]=
: assigned
[   29.956009] pci 0000:11:02.0: bridge window [mem 0xe2aaa00000-0xed553ff=
fff 64bit pref]: assigned
[   29.956011] pci 0000:11:03.0: bridge window [mem 0xd3e00000-0xdbcfffff]=
: assigned
[   29.956013] pci 0000:11:03.0: bridge window [mem 0xed55400000-0xf7ffdff=
fff 64bit pref]: assigned
[   29.956016] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956017] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956020] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956021] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956024] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956025] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956027] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956029] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956031] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956033] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956037] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956039] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956041] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956042] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956044] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956046] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956048] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956050] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956052] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956053] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956056] pci 0000:11:00.0: PCI bridge to [bus 12]
[   29.956075] pci 0000:11:01.0: PCI bridge to [bus 13-21]
[   29.956082] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xcbeffff=
f]
[   29.956088] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xe2aa9=
fffff 64bit pref]
[   29.956098] pci 0000:11:02.0: PCI bridge to [bus 22-30]
[   29.956105] pci 0000:11:02.0:   bridge window [mem 0xcbf00000-0xd3dffff=
f]
[   29.956110] pci 0000:11:02.0:   bridge window [mem 0xe2aaa00000-0xed553=
fffff 64bit pref]
[   29.956120] pci 0000:11:03.0: PCI bridge to [bus 31-3e]
[   29.956127] pci 0000:11:03.0:   bridge window [mem 0xd3e00000-0xdbcffff=
f]
[   29.956132] pci 0000:11:03.0:   bridge window [mem 0xed55400000-0xf7ffd=
fffff 64bit pref]
[   29.956142] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   29.956160] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   29.956167] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[   29.956174] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[   29.956184] pcieport 0000:0f:00.0: PCI bridge to [bus 10-3f]
[   29.956188] pcieport 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[   29.956193] pcieport 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdb=
ffffff]
[   29.956198] pcieport 0000:0f:00.0:   bridge window [mem 0xd800000000-0x=
f7ffffffff 64bit pref]
[   29.956204] PCI: No. 2 try to assign unassigned res
[   29.956208] pcieport 0000:0f:00.0: bridge window [io  0xb000-0xdfff]: r=
eleasing
[   29.956214] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref disabled] to [bus 12] (unused)
[   29.956218] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff disabled] to [bus 12] (unused)
[   29.956222] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref disabled] to [bus 3f] (unused)
[   29.956225] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff disabled] to [bus 3f] (unused)
[   29.956233] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: can=
't assign; no space
[   29.956236] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: fai=
led to assign
[   29.956239] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: can=
't assign; no space
[   29.956242] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: fai=
led to assign
[   29.956246] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   29.956249] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   29.956252] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   29.956255] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   29.956261] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956264] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956267] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956270] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956273] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956275] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956278] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956281] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956284] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956287] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956291] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956293] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956295] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956297] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956299] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956301] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956303] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956304] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956306] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   29.956308] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   29.956311] pci 0000:11:00.0: PCI bridge to [bus 12]
[   29.956330] pci 0000:11:01.0: PCI bridge to [bus 13-21]
[   29.956337] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xcbeffff=
f]
[   29.956343] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xe2aa9=
fffff 64bit pref]
[   29.956352] pci 0000:11:02.0: PCI bridge to [bus 22-30]
[   29.956360] pci 0000:11:02.0:   bridge window [mem 0xcbf00000-0xd3dffff=
f]
[   29.956365] pci 0000:11:02.0:   bridge window [mem 0xe2aaa00000-0xed553=
fffff 64bit pref]
[   29.956374] pci 0000:11:03.0: PCI bridge to [bus 31-3e]
[   29.956382] pci 0000:11:03.0:   bridge window [mem 0xd3e00000-0xdbcffff=
f]
[   29.956387] pci 0000:11:03.0:   bridge window [mem 0xed55400000-0xf7ffd=
fffff 64bit pref]
[   29.956396] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   29.956415] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   29.956422] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[   29.956427] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[   29.956436] pcieport 0000:0f:00.0: PCI bridge to [bus 10-3f]
[   29.956441] pcieport 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdb=
ffffff]
[   29.956444] pcieport 0000:0f:00.0:   bridge window [mem 0xd800000000-0x=
f7ffffffff 64bit pref]
[   29.956782] pcieport 0000:10:00.0: enabling device (0000 -> 0002)
[   29.957451] pcieport 0000:11:01.0: enabling device (0000 -> 0002)
[   29.957622] pcieport 0000:11:01.0: pciehp: Slot #1 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   29.958270] pcieport 0000:11:02.0: enabling device (0000 -> 0002)
[   29.958633] pcieport 0000:11:02.0: pciehp: Slot #2 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   29.959215] pcieport 0000:11:03.0: enabling device (0000 -> 0002)
[   29.959465] pcieport 0000:11:03.0: pciehp: Slot #3 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   32.251314] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[   32.311125] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[   32.330982] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[   35.687883] r8169 0000:05:00.0 enp5s0: configuring for phy/internal lin=
k mode
[   35.711193] bridge: filtering via arp/ip/ip6tables is no longer availab=
le by default. Update your scripts to load br_netfilter if you need this.
[   38.710176] r8169 0000:05:00.0 enp5s0: Link is Up - 1Gbps/Full - flow c=
ontrol off
[   41.930036] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   41.930130] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930136] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930139] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930146] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930150] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930153] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930156] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930159] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930162] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   41.930187] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   41.930192] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   41.930196] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   41.930199] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   41.930203] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   41.930207] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   47.880740] elogind-daemon[2897]: New session 2 of user achim.
[   47.919007] elogind-daemon[2897]: PID 4178 for service 'openrc-user' ui=
d 1001 inherited audit session 2 from its parent, ignoring inherited audit=
 ID.
[   79.933108] PM: suspend entry (deep)
[   79.943712] Filesystems sync: 0.010 seconds
[   79.949936] Freezing user space processes
[   79.951150] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[   79.951154] OOM killer disabled.
[   79.951155] Freezing remaining freezable tasks
[   79.952280] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[   79.952311] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[   79.966153] queueing ieee80211 work while going to suspend
[   79.991297] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[   79.991304] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[   79.995421] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[   79.995429] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x000000009de47829
[   79.995437] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.995531] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[   79.995551] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[   79.995601] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   79.995604] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   79.995606] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   79.995609] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   79.995612] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   79.995620] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   79.995626] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[   80.000541] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[   80.000722] ata2.00: Entering standby power mode
[   80.007874] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[   80.007887] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   80.007890] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[   80.007900] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   80.024542] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[   80.024553] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[   80.024588] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[   80.062435] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   80.062863] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   80.080624] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   80.091257] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   80.091278] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   80.091982] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[   80.092589] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[   80.092613] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[   80.092620] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000a3d59cce) mode(1)
[   80.092629] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   80.092633] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   80.092635] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   80.093661] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   80.093669] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   80.093674] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[   80.093677] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   80.093680] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   80.093685] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[   80.093719] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[   80.100871] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   81.404921] PM: suspend devices took 1.450 seconds
[   81.599682] thunderbolt 0000:71:00.0: suspending...
[   81.599687] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[   81.600758] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[   81.601460] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[   81.601520] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[   81.601929] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[   81.602435] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[   81.602845] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[   81.602849] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[   81.603078] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   81.603207] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   81.603259] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[   81.603391] thunderbolt 0000:71:00.0: 0: suspending switch
[   81.603394] thunderbolt 0000:71:00.0: 1: suspending switch
[   81.603397] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[   81.604023] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[   81.605233] thunderbolt 0000:71:00.0: suspend finished
[   81.605235] thunderbolt 0000:71:00.0: stopping RX ring 0
[   81.605240] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[   81.605256] thunderbolt 0000:71:00.0: stopping TX ring 0
[   81.605260] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[   81.605271] thunderbolt 0000:71:00.0: control channel stopped
[   81.788985] ACPI: PM: Preparing to enter system sleep state S3
[   82.098973] ACPI: PM: Saving platform NVS memory
[   82.099436] Disabling non-boot CPUs ...
[   82.099438] Wakeup pending. Abort CPU freeze
[   82.099439] Non-boot CPUs are not disabled
[   82.099455] ACPI: PM: Waking up from system sleep state S3
[   82.100406] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   82.566587] thunderbolt 0000:71:00.0: control channel starting...
[   82.566593] thunderbolt 0000:71:00.0: starting TX ring 0
[   82.566599] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[   82.566603] thunderbolt 0000:71:00.0: starting RX ring 0
[   82.566607] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[   82.566614] thunderbolt 0000:71:00.0: resuming...
[   82.566616] thunderbolt 0000:71:00.0: 0: resuming switch
[   82.566619] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[   82.567040] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   82.567448] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   82.567454] thunderbolt 0000:71:00.0: 0: disabling wakeup
[   82.569917] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[   82.569995] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[   82.570074] thunderbolt 0000:71:00.0: 0:1: is connected, link is not up=
 (state: 1), retrying...
[   82.595530] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[   82.596957] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[   82.670778] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[   82.671223] thunderbolt 0000:71:00.0: 1: resuming switch
[   82.671530] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[   82.671836] thunderbolt 0000:71:00.0: 1: link: USB4
[   82.671838] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[   82.672085] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[   82.672139] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[   82.672193] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   82.672197] thunderbolt 0000:71:00.0: 1: disabling wakeup
[   82.674731] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[   82.675515] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[   82.676800] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[   82.676908] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[   82.676918] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   82.677253] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[   82.677714] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[   82.678933] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[   82.679511] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[   82.680786] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[   82.681488] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[   82.681491] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[   82.681494] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   82.681571] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0xa828600=
0
[   82.681573] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x00003ac=
b
[   82.681576] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[   82.681925] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x3=
acba828
[   82.682774] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[   82.683693] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[   82.683696] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[   82.683825] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[   82.683954] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[   82.684439] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[   82.684863] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[   82.685013] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[   82.685016] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[   82.685018] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   82.685021] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[   82.685024] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   82.685026] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.685221] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   82.685223] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[   82.685226] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[   82.685228] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.685231] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.685233] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.685291] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[   82.685293] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[   82.685394] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[   82.685396] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[   82.685399] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[   82.685401] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[   82.685404] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   82.685406] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   82.685611] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   82.685614] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[   82.685616] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   82.685619] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.685621] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.685623] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.685717] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[   82.685891] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[   82.685894] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[   82.686027] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[   82.686283] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[   82.686432] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[   82.686433] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[   82.686435] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   82.686437] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[   82.686439] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   82.686441] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.686636] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   82.686638] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[   82.686640] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[   82.686642] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.686643] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.686645] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.686702] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[   82.686703] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[   82.686821] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[   82.686823] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[   82.686824] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[   82.686826] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[   82.686828] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   82.686830] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.687032] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   82.687034] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[   82.687036] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   82.687038] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.687039] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.687041] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.687134] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[   82.687278] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[   82.790573] thunderbolt 0000:71:00.0: resume finished
[   82.790602] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[   82.790624] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[   82.790775] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[   82.790780] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[   82.790783] thunderbolt 0000:71:00.0: no suitable DP IN adapter availab=
le, not tunneling
[   82.790794] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[   82.790800] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[   82.790804] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[   82.985987] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[   82.985996] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[   82.988352] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[   82.988374] amdgpu 0000:72:00.0: PSP is resuming...
[   82.999397] nvme nvme0: D3 entry latency set to 10 seconds
[   83.002939] nvme nvme0: 16/0/0 default/read/poll queues
[   83.011493] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[   83.312014] ata3: SATA link down (SStatus 0 SControl 300)
[   83.312976] ata4: SATA link down (SStatus 0 SControl 300)
[   83.313054] ata1: SATA link down (SStatus 0 SControl 300)
[   83.470391] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[   83.476954] sd 1:0:0:0: [sda] Starting disk
[   83.483414] ata2.00: configured for UDMA/133
[   83.483454] ata2.00: Entering active power mode
[   83.805830] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[   83.813426] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[   83.813428] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[   83.813432] amdgpu 0000:72:00.0: SMU is resuming...
[   83.838689] amdgpu 0000:72:00.0: SMU is resumed successfully!
[   83.846318] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[   83.846354] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[   83.846480] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.847130] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.847771] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.848415] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.849060] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.849707] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.850368] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.851015] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.851662] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.852309] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.852956] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.853603] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.854250] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.854896] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.855543] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.856190] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.856836] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.857483] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.858129] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.858776] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.859423] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.860069] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.860716] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.861363] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.862010] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.862657] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.863303] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.863950] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.864597] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.865244] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.865890] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.866537] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.866541] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[   83.866548] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D -5)
[   83.866553] amdgpu 0000:72:00.0: [drm] *ERROR* lttpr_caps phy_repeater_=
cnt is 0x0, forcing it to 0x80.
[   83.866556] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] lttpr_caps=
 forced phy_repeater_cnt =3D 128
[   83.866562] amdgpu 0000:72:00.0: [drm] *ERROR* LTTPR count is nonzero b=
ut invalid lane count reported. Assuming no LTTPR present.
[   83.866564] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 0
[   83.866601] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.867248] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.867895] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.868542] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.869188] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.869835] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.870390] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.871037] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.871683] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.872330] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.872977] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.873624] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.874271] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.874917] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.875558] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.876198] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.876839] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.877479] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.878120] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.878761] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.879401] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.880042] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.880682] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.881323] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.881963] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.882604] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.883244] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.883885] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.884525] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.885166] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.885806] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.886447] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[   83.886451] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[   83.886455] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D -5)
[   83.886475] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   83.886483] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[   83.886488] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[   83.886493] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[   83.886524] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   83.886531] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[   83.886550] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[   83.886554] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[   83.886573] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[   83.886577] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[   83.886596] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[   83.886600] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[   83.887403] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[   83.887416] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.887425] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.887429] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[   83.887434] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.887438] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.887442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[   83.887446] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.887450] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.887454] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[   83.887458] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
007d42a3ba edid same=3D0
[   83.887462] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D0
[   83.887466] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: dc_sink didn't change.
[   83.887483] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887496] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887499] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.887503] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.887506] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[   83.887517] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887528] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887531] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.887535] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.887539] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[   83.887549] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887560] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887563] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.887567] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.887570] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[   83.887581] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887592] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.887595] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.887599] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.887602] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[   83.887684] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   83.887697] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   83.887791] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   83.887797] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   83.887815] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000ca3e87a4
[   83.887849] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887852] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887854] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887861] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887866] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887868] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887871] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887873] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.887881] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[   83.887885] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
0000c7dd911e: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[   83.887889] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[   83.887892] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[   83.887894] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[   83.887990] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[   83.889077] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000d5e04e5c) mode(1)
[   83.905851] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   83.905855] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   83.905858] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   83.905863] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   83.905867] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   83.905893] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[   83.906111] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   83.906116] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[   83.906121] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[   83.906125] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.906129] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[   83.906133] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[   83.906137] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.906140] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[   83.906144] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[   83.906148] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.906152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   83.906155] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   83.906159] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.906163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[   83.906167] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   83.906171] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[   83.906175] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[   83.906179] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.906182] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[   83.906186] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[   83.906190] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.906194] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[   83.906197] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[   83.906201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.906205] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[   83.906208] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[   83.906212] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.925353] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   83.925367] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   83.925372] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[   83.925378] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[   83.925382] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   83.925907] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[   83.925919] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[   83.939277] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[   83.939283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[   83.939314] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939318] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939322] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939325] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939327] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939330] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939333] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939336] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939339] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.939342] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[   83.939364] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   83.939392] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[   83.939394] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[   83.939396] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[   83.939397] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[   83.939399] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[   83.939400] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[   83.939402] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[   83.939403] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[   83.939405] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[   83.939407] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[   83.939408] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[   83.939410] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[   83.939412] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[   83.939413] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[   83.941756] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   83.941837] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941845] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941852] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941856] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941859] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941863] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941866] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941869] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.941892] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   83.941897] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   83.941901] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.941905] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   83.941910] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   83.941918] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[   83.993623] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[   83.993632] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   83.993637] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   83.993645] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   84.023043] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   84.023057] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   84.023062] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   84.023066] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   84.023070] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   84.023075] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   84.023083] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from connected to disconnected
[   84.023087] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] disconnected
[   84.023091] amdgpu 0000:72:00.0: [drm:drm_edid_connector_update] [CONNE=
CTOR:456:DP-2] EDID changed, epoch counter 4
[   84.023106] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   84.023110] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   84.023114] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   84.023118] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   84.023122] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   84.023126] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   84.023130] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   84.023133] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   84.023137] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] No conn=
ectors reported connected with modes
[   84.023142] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   84.023147] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   84.023151] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   84.023155] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? no
[   84.023159] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   84.023163] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   84.023167] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   84.023171] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   84.023177] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   84.023182] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   84.023242] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[   84.023255] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000cdc7683e
[   84.023269] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023273] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023276] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023280] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023283] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023286] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023289] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023293] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023296] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023299] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.023487] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[   84.023512] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[   84.023698] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   84.023703] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   84.023706] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   84.023710] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   84.023715] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   84.023725] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   84.023733] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[   84.039444] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 6ms in mpc2_assert_idle_mpcc line:475
[   84.039458] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   84.039461] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[   84.039473] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   84.056142] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[   84.056154] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[   84.056158] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000004ff4970e) mode(1)
[   84.056163] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   84.056165] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   84.056167] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   84.056927] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   84.056932] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   84.056935] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 2 dpms: 3
[   84.056938] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   84.056942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[   84.057930] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   84.057934] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[   84.057937] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   84.057954] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   84.057957] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   84.057963] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   84.057966] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   84.057970] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   84.057972] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   84.057975] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   84.057978] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   84.057981] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   84.057984] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] disconnected
[   84.057986] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   84.057989] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   84.057992] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   84.057995] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   84.057998] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   84.058000] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   84.058003] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   84.058006] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   84.058009] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] No conn=
ectors reported connected with modes
[   84.058011] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   84.058014] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   84.058017] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   84.058020] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? no
[   84.058023] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   84.058026] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   84.058029] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   84.058032] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   84.058036] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   84.058040] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   84.058061] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058064] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058067] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058069] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058071] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058074] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058076] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058079] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058081] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058084] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.058097] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   89.228995] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D0 en=3D0
[   89.229014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[   89.229023] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[   89.229032] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[   89.234409] PM: resume devices took 6.250 seconds
[   89.234658] OOM killer enabled.
[   89.234660] Restarting tasks: Starting
[   89.234929] Restarting tasks: Done
[   89.234941] efivarfs: resyncing variable state
[   89.235027] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   89.235428] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   89.238043] efivarfs: finished resyncing variable state
[   89.247394] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247400] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247403] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247405] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247407] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247409] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247412] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247414] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247416] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247418] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.247433] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   89.253264] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253268] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253271] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253273] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253276] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253278] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253280] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253283] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253287] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253299] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   89.258067] PM: suspend exit
[  104.910261] elogind-daemon[2897]: New session 3 of user achim.
[  270.274339] thunderbolt 0-1: device disconnected
[  270.275395] thunderbolt 0000:71:00.0: stopping RX ring 0
[  270.275402] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  270.275418] thunderbolt 0000:71:00.0: stopping TX ring 0
[  270.275424] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  270.275435] thunderbolt 0000:71:00.0: control channel stopped
[  270.275662] thunderbolt 0000:71:00.0: freeing RX ring 0
[  270.275688] thunderbolt 0000:71:00.0: freeing TX ring 0
[  270.275722] thunderbolt 0000:71:00.0: shutdown
[  273.337344] thunderbolt 0000:71:00.0: IOMMU DMA protection is enabled
[  273.337351] thunderbolt 0000:71:00.0: total paths: 21
[  273.337807] thunderbolt 0000:71:00.0: allocating TX ring 0 of size 10
[  273.337846] thunderbolt 0000:71:00.0: allocating RX ring 0 of size 10
[  273.337879] thunderbolt 0000:71:00.0: control channel created
[  273.337884] thunderbolt 0000:71:00.0: using software connection manager
[  273.338120] thunderbolt 0000:71:00.0: created link from 0000:0f:00.0
[  273.338157] thunderbolt 0000:71:00.0: created link from 0000:0f:01.0
[  273.338280] thunderbolt 0000:71:00.0: NHI initialized, starting thunder=
bolt
[  273.338283] thunderbolt 0000:71:00.0: control channel starting...
[  273.338286] thunderbolt 0000:71:00.0: starting TX ring 0
[  273.338294] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  273.338299] thunderbolt 0000:71:00.0: starting RX ring 0
[  273.338307] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  273.338316] thunderbolt 0000:71:00.0: security level set to user
[  273.338502] thunderbolt 0000:71:00.0: current switch config:
[  273.338505] thunderbolt 0000:71:00.0:  USB4 Switch: 174c:2428 (Revision=
: 0, TB Version: 32)
[  273.338510] thunderbolt 0000:71:00.0:   Max Port Number: 11
[  273.338514] thunderbolt 0000:71:00.0:   Config:
[  273.338517] thunderbolt 0000:71:00.0:    Upstream Port Number: 5 Depth:=
 0 Route String: 0x0 Enabled: 1, PlugEventsDelay: 255ms
[  273.338522] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[  273.340815] thunderbolt 0000:71:00.0: initializing Switch at 0x0 (depth=
: 0, up port: 5)
[  273.342994] thunderbolt 0000:71:00.0: 0: credit allocation parameters:
[  273.342998] thunderbolt 0000:71:00.0: 0:  USB3: 64
[  273.343001] thunderbolt 0000:71:00.0: 0:  DP AUX: 2
[  273.343003] thunderbolt 0000:71:00.0: 0:  DP main: 0
[  273.343006] thunderbolt 0000:71:00.0: 0:  PCIe: 64
[  273.343008] thunderbolt 0000:71:00.0: 0:  DMA: 32
[  273.345081] thunderbolt 0000:71:00.0: 0: DROM version: 1
[  273.345697] thunderbolt 0000:71:00.0: 0: uid: 0x5a447f00174c872d
[  273.346366] thunderbolt 0000:71:00.0:  Port 1: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  273.346370] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  273.346372] thunderbolt 0000:71:00.0:   Max counters: 7
[  273.346375] thunderbolt 0000:71:00.0:   NFC Credits: 0x4ae00000
[  273.346377] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  273.346993] thunderbolt 0000:71:00.0:  Port 2: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  273.346997] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  273.346999] thunderbolt 0000:71:00.0:   Max counters: 7
[  273.347001] thunderbolt 0000:71:00.0:   NFC Credits: 0x8ae00000
[  273.347004] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  273.347671] thunderbolt 0000:71:00.0:  Port 3: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  273.347674] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  273.347676] thunderbolt 0000:71:00.0:   Max counters: 7
[  273.347679] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[  273.347681] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  273.348283] thunderbolt 0000:71:00.0:  Port 4: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  273.348286] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  273.348288] thunderbolt 0000:71:00.0:   Max counters: 7
[  273.348291] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[  273.348293] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  273.348440] thunderbolt 0000:71:00.0:  Port 5: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: NHI (0x2))
[  273.348443] thunderbolt 0000:71:00.0:   Max hop id (in/out): 20/27
[  273.348446] thunderbolt 0000:71:00.0:   Max counters: 0
[  273.348448] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  273.348450] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  273.348587] thunderbolt 0000:71:00.0:  Port 6: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[  273.348590] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  273.348593] thunderbolt 0000:71:00.0:   Max counters: 1
[  273.348595] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  273.348597] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  273.348742] thunderbolt 0000:71:00.0:  Port 7: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[  273.348745] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  273.348748] thunderbolt 0000:71:00.0:   Max counters: 1
[  273.348750] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  273.348752] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  273.348889] thunderbolt 0000:71:00.0:  Port 8: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[  273.348892] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[  273.348894] thunderbolt 0000:71:00.0:   Max counters: 1
[  273.348897] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  273.348899] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  273.349035] thunderbolt 0000:71:00.0:  Port 9: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[  273.349039] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[  273.349041] thunderbolt 0000:71:00.0:   Max counters: 1
[  273.349043] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  273.349046] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  273.349190] thunderbolt 0000:71:00.0:  Port 10: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[  273.349193] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[  273.349196] thunderbolt 0000:71:00.0:   Max counters: 0
[  273.349198] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  273.349200] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  273.349336] thunderbolt 0000:71:00.0:  Port 11: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[  273.349340] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[  273.349342] thunderbolt 0000:71:00.0:   Max counters: 0
[  273.349344] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  273.349347] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  273.349349] thunderbolt 0000:71:00.0: 0: running quirk_stuck_pending
[  273.349356] thunderbolt 0000:71:00.0: 0:5: pending bit does not clear, =
reading it once
[  273.351006] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  273.351075] thunderbolt 0000:71:00.0: 0: TMU: current mode: bi-directio=
nal, HiFi
[  273.352262] thunderbolt 0000:71:00.0: 0: NVM version 200011.240521
[  273.352466] thunderbolt 0000:71:00.0: 0: TMU: mode change bi-directiona=
l, HiFi -> uni-directional, LowRes requested
[  273.352765] thunderbolt 0000:71:00.0: 0: TMU: mode set to: uni-directio=
nal, LowRes
[  273.352976] thunderbolt 0000:71:00.0: 0: resetting
[  273.353912] thunderbolt 0000:71:00.0: acking hot unplug event on 0:1
[  273.356544] usb 3-1: USB disconnect, device number 2
[  273.356548] usb 3-1.4: USB disconnect, device number 3
[  273.356551] usb 3-1.4.1: USB disconnect, device number 4
[  273.356553] usb 3-1.4.1.5: USB disconnect, device number 6
[  273.371055] usb 3-1.4.3: USB disconnect, device number 7
[  273.371061] usb 3-1.4.3.4: USB disconnect, device number 9
[  273.383738] usb 3-1.4.5: USB disconnect, device number 8
[  273.383885] r8152 4-1.4.2:1.0 enp112s0u1u4u2: Stop submitting intr, sta=
tus -71
[  273.384376] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  273.384742] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  273.384774] thunderbolt 0000:71:00.0: 0:1: got unplug event for disconn=
ected port, ignoring
[  273.406454] usb 4-1: USB disconnect, device number 2
[  273.406460] usb 4-1.4: USB disconnect, device number 3
[  273.406463] usb 4-1.4.1: USB disconnect, device number 4
[  273.411694] r8152-cfgselector 4-1.4.2: USB disconnect, device number 5
[  273.601790] usb 4-1.4.3: USB disconnect, device number 6
[  276.252652] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  276.252706] thunderbolt 0000:71:00.0: 0:1: hotplug: scanning
[  276.253680] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  276.254232] thunderbolt 0000:71:00.0: current switch config:
[  276.254239] thunderbolt 0000:71:00.0:  USB4 Switch: 8087:b26 (Revision:=
 3, TB Version: 32)
[  276.254243] thunderbolt 0000:71:00.0:   Max Port Number: 19
[  276.254246] thunderbolt 0000:71:00.0:   Config:
[  276.254248] thunderbolt 0000:71:00.0:    Upstream Port Number: 1 Depth:=
 0 Route String: 0x0 Enabled: 0, PlugEventsDelay: 10ms
[  276.254252] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[  276.256296] thunderbolt 0000:71:00.0: initializing Switch at 0x1 (depth=
: 1, up port: 1)
[  276.256460] thunderbolt 0000:71:00.0: 1: link: USB4
[  276.256463] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  276.258420] thunderbolt 0000:71:00.0: 1: credit allocation parameters:
[  276.258423] thunderbolt 0000:71:00.0: 1:  USB3: 14
[  276.258426] thunderbolt 0000:71:00.0: 1:  DP AUX: 1
[  276.258428] thunderbolt 0000:71:00.0: 1:  DP main: 18
[  276.258431] thunderbolt 0000:71:00.0: 1:  PCIe: 32
[  276.261592] thunderbolt 0000:71:00.0: 1: DROM version: 1
[  276.261952] thunderbolt 0000:71:00.0: 1: uid: 0x643a0900808732fc
[  276.262382] thunderbolt 0000:71:00.0:  Port 1: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  276.262386] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  276.262389] thunderbolt 0000:71:00.0:   Max counters: 16
[  276.262391] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[  276.262394] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  276.262851] thunderbolt 0000:71:00.0:  Port 2: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  276.262854] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  276.262857] thunderbolt 0000:71:00.0:   Max counters: 16
[  276.262859] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[  276.262861] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  276.263298] thunderbolt 0000:71:00.0:  Port 3: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  276.263302] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  276.263304] thunderbolt 0000:71:00.0:   Max counters: 16
[  276.263307] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[  276.263309] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  276.263754] thunderbolt 0000:71:00.0:  Port 4: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  276.263758] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  276.263761] thunderbolt 0000:71:00.0:   Max counters: 16
[  276.263763] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[  276.263766] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  276.263769] thunderbolt 0000:71:00.0: 1:5: disabled by eeprom
[  276.263771] thunderbolt 0000:71:00.0: 1:6: disabled by eeprom
[  276.263774] thunderbolt 0000:71:00.0: 1:7: disabled by eeprom
[  276.263777] thunderbolt 0000:71:00.0: 1:8: disabled by eeprom
[  276.263862] thunderbolt 0000:71:00.0:  Port 9: 8086:b26 (Revision: 3, T=
B Version: 1, Type: PCIe (0x100102))
[  276.263866] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  276.263869] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.263871] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[  276.263874] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.263986] thunderbolt 0000:71:00.0:  Port 10: 8086:b26 (Revision: 3, =
TB Version: 1, Type: PCIe (0x100101))
[  276.263990] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  276.263993] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.263995] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[  276.263998] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.264001] thunderbolt 0000:71:00.0: 1:11: disabled by eeprom
[  276.264003] thunderbolt 0000:71:00.0: 1:12: disabled by eeprom
[  276.264185] thunderbolt 0000:71:00.0:  Port 13: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[  276.264189] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[  276.264192] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.264195] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  276.264197] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.264365] thunderbolt 0000:71:00.0:  Port 14: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[  276.264367] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[  276.264369] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.264371] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  276.264372] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.264628] thunderbolt 0000:71:00.0:  Port 15: 8086:b26 (Revision: 1, =
TB Version: 1, Type: Inactive (0x0))
[  276.264631] thunderbolt 0000:71:00.0:   Max hop id (in/out): 0/0
[  276.264633] thunderbolt 0000:71:00.0:   Max counters: 0
[  276.264634] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  276.264636] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  276.264725] thunderbolt 0000:71:00.0:  Port 16: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200102))
[  276.264728] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  276.264730] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.264731] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  276.264733] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.264819] thunderbolt 0000:71:00.0:  Port 17: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[  276.264822] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  276.264824] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.264825] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  276.264827] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.264913] thunderbolt 0000:71:00.0:  Port 18: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[  276.264916] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  276.264918] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.264919] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  276.264921] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.265024] thunderbolt 0000:71:00.0:  Port 19: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[  276.265026] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  276.265028] thunderbolt 0000:71:00.0:   Max counters: 2
[  276.265029] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  276.265031] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  276.265033] thunderbolt 0000:71:00.0: 1: running quirk_dp_credit_alloca=
tion
[  276.265128] thunderbolt 0000:71:00.0: 1: current link speed 20.0 Gb/s
[  276.265130] thunderbolt 0000:71:00.0: 1: current link width symmetric, =
single lane
[  276.265386] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[  276.267454] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  276.267541] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  276.268529] thunderbolt 0-1: new device found, vendor=3D0xd4 device=3D0=
xc052
[  276.268532] thunderbolt 0-1: DELL U3225QE
[  276.268652] thunderbolt 0000:71:00.0: 1: NVM version 44.83
[  276.269044] thunderbolt 0000:71:00.0: 0:2: is connected, link is not up=
 (state: 1), retrying...
[  276.269968] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[  276.270074] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  276.379170] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  276.380516] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[  276.381014] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  276.382196] thunderbolt 0000:71:00.0: 1:1: total credits changed 60 -> =
120
[  276.382241] thunderbolt 0000:71:00.0: 1:2: total credits changed 60 -> =
0
[  276.382333] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  276.384162] thunderbolt 0000:71:00.0: 0:1: reading NVM authentication s=
tatus of retimers
[  276.588795] thunderbolt 0000:71:00.0: 0:1: disabling sideband transacti=
ons
[  276.691051] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  276.691056] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  276.691060] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  276.691129] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x84c0e00=
0
[  276.691133] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x002d665=
5
[  276.691136] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x03e8000=
0
[  276.691420] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x2=
d665584c0
[  276.692159] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  276.693820] thunderbolt 0000:71:00.0: 1:1: reading NVM authentication s=
tatus of retimers
[  276.787101] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  276.897777] thunderbolt 0000:71:00.0: 1:1: disabling sideband transacti=
ons
[  276.999893] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  277.000031] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  277.000076] thunderbolt 0000:71:00.0: 1:16: available bandwidth for new=
 USB3 tunnel 36000/36000 Mb/s
[  277.000187] thunderbolt 0000:71:00.0: 1:16: maximum required bandwidth =
for USB3 tunnel 9000 Mb/s
[  277.000194] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  277.000198] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  277.000642] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  277.001042] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  277.001188] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  277.001190] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  277.001192] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  277.001194] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  277.001196] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  277.001197] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.001360] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  277.001362] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  277.001364] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  277.001366] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  277.001367] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  277.001369] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.001415] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  277.001416] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  277.001503] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  277.001505] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  277.001506] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  277.001508] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  277.001510] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  277.001511] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  277.001687] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  277.001689] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  277.001691] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  277.001692] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  277.001694] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  277.001696] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.001796] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  277.001983] thunderbolt 0000:71:00.0: 1:3: is unplugged (state: 7)
[  277.002064] thunderbolt 0000:71:00.0: 1:13: DP adapter HPD set, queuing=
 hotplug
[  277.002198] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  277.002359] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  277.002538] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  277.002541] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 9
[  277.002543] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  277.002545] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  277.002547] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  277.002549] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.002773] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  277.002777] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
9 Out HopID: 8
[  277.002779] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  277.002781] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  277.002783] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  277.002785] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.002852] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  277.002855] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  277.002942] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  277.002945] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 9
[  277.002946] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  277.002948] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  277.002950] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  277.002952] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.003131] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  277.003133] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
6 Out HopID: 8
[  277.003135] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  277.003137] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  277.003138] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  277.003140] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.003227] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  277.003366] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[  277.003370] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  277.003374] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[  277.003377] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  277.003562] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  277.003569] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  277.003636] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  277.003684] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  277.004075] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  277.004078] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  277.004513] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  277.004880] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  277.005073] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  277.005111] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  277.005241] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  277.005279] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  277.005319] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  277.005323] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  277.005770] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  277.005773] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  277.005911] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  277.005913] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  277.006093] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  277.006096] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 10
[  277.006099] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  277.006102] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  277.006105] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  277.006108] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  277.006296] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  277.006299] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 9
[  277.006302] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  277.006306] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  277.006308] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  277.006311] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.006369] thunderbolt 0000:71:00.0: Video path activation complete
[  277.006373] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  277.006502] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  277.006505] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 11
[  277.006509] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  277.006512] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  277.006515] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  277.006518] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  277.006684] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  277.006687] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 13 Out HopID: 8
[  277.006690] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  277.006693] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  277.006696] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  277.006699] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.006745] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  277.006748] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  277.006837] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  277.006840] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  277.006843] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  277.006846] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  277.006849] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  277.006852] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  277.007025] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  277.007027] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 10 Out HopID: 8
[  277.007030] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  277.007033] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  277.007036] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  277.007039] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  277.007128] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  277.007473] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  277.007512] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  277.007514] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  277.032666] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  277.046602] usb 3-1: new high-speed USB device number 10 using xhci_hcd
[  277.085477] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  277.085488] [drm:reset_connection] [Link 0] > HDCP_UNINITIALIZED
[  277.086301] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  277.086311] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  277.086329] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  277.086960] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  277.087656] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  277.087664] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  277.087669] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  277.088268] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  277.088882] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.090082] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.091291] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.092501] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.093706] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.094917] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.096127] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.097342] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.098552] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.099762] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.100972] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.102182] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.103390] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.104600] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.105810] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.107022] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.108233] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.109443] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.110653] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.111864] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.112033] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  277.113070] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.114276] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.115484] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.116697] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.117908] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.119113] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.120321] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.121527] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.122733] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.123939] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.125145] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.126351] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  277.126356] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  277.126360] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  277.126995] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  277.127722] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  277.128320] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  277.167472] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  277.168345] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 1e c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  277.168944] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  277.169536] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  277.169786] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  277.170275] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  277.170869] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  277.171459] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  277.171463] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  277.171618] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[  277.171627] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  277.171914] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  277.172052] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  277.172271] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[  277.172323] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  277.172573] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[  277.172577] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/10080 Mb/s
[  277.172788] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  277.173135] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  277.173417] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  277.173539] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  277.173545] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  277.173548] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  277.173617] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  277.173620] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  277.174008] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  277.174868] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  277.174873] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  277.174878] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  277.174882] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  277.175478] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  277.176076] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  277.176691] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  277.177287] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  277.177889] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  277.178489] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  277.179085] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  277.179675] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  277.180269] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  277.180866] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  277.181179] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  277.181184] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  277.181523] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  277.182121] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  277.182126] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  277.213376] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  277.213386] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  277.213392] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  277.213397] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  277.213402] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  277.213406] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  277.213415] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  277.213419] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  277.214014] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  277.214650] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  277.215245] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  277.215249] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  277.215253] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  277.215257] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  277.215260] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  277.215265] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  277.215269] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D0000000063284c54 is now Connected prev_sink=3D000000000=
0000000 edid same=3D0
[  277.215944] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  277.215950] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  277.218971] usb 3-1: New USB device found: idVendor=3D1d5c, idProduct=
=3D5801, bcdDevice=3D1.01
[  277.219177] usb 3-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[  277.219176] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  277.219181] usb 3-1: Product: USB2.0 Hub
[  277.219184] usb 3-1: Manufacturer: Fresco Logic, Inc.
[  277.221240] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  277.221847] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  277.221852] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  277.222455] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  277.222460] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  277.222766] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  277.223381] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  277.223984] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  277.224589] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  277.225643] hub 3-1:1.0: USB hub found
[  277.227486] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  277.227805] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  277.228122] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 1e
[  277.228478] hub 3-1:1.0: 6 ports detected
[  277.232859] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  277.262647] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  277.266028] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  277.283328] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  277.285425] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  277.302052] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  277.302362] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  277.317288] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  277.317303] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR3x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  277.319402] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  277.320002] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  277.320010] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  277.320602] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D1
[  277.320608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
00000063284c54
[  277.320619] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  277.320626] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  277.320631] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  277.320636] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  277.320641] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  277.320645] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  277.321243] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  277.321249] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  277.321253] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  277.321258] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  277.321262] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  277.321267] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  277.321271] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  277.321277] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  277.321281] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  277.321285] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  277.321288] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  277.321296] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[  277.321318] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  277.321323] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  277.321331] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  277.321335] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  277.321339] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  277.321343] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  277.321346] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  277.321350] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  277.321353] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  277.321356] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from disconnected to connected
[  277.321528] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  277.321533] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  277.321538] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  277.321542] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  277.321547] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  277.321551] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  277.321557] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  277.321561] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  277.321564] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  277.321593] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.321611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.321741] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.321755] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  277.321760] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.321861] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.321874] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  277.321878] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.321980] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.321994] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  277.321998] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322110] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322127] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322225] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322235] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322319] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322329] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322413] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322423] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322509] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322520] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322607] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322618] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322702] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322712] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322793] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322804] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.322895] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322906] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  277.322986] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.322998] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  277.323076] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323087] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  277.323156] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323165] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323237] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323324] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323336] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323399] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323407] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323473] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323480] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323548] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323555] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323622] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323630] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323697] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323707] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323800] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323810] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323889] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323899] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.323977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.323987] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  277.324081] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324095] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  277.324175] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324187] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  277.324264] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324276] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  277.324353] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324365] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  277.324442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324454] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  277.324531] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324542] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  277.324620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324634] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  277.324716] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324723] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  277.324780] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324787] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  277.324846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324853] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  277.324926] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.324938] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  277.325010] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325021] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  277.325093] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325104] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  277.325176] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325188] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  277.325247] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325254] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  277.325310] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325317] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  277.325406] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325419] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  277.325563] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325586] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  277.325699] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325713] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  277.325841] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325854] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  277.325971] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.325985] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  277.326128] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.326152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  277.326274] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  277.326282] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  277.326291] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  277.326299] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  277.326307] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  277.326335] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  277.326345] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  277.326353] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  277.326361] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  277.326369] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  277.326376] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  277.326384] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  277.326392] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  277.326400] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  277.326408] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  277.326416] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  277.326424] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  277.326432] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  277.326440] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  277.326448] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  277.326455] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  277.326463] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  277.326471] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  277.326479] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  277.326487] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  277.326495] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  277.326503] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  277.326511] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  277.326519] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  277.326526] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  277.326535] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  277.326542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  277.326550] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  277.326558] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  277.326566] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  277.326574] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  277.326582] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  277.326590] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  277.326598] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  277.326606] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  277.326614] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  277.326622] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  277.326630] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  277.326638] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  277.326646] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  277.326653] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  277.326661] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  277.326669] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  277.326677] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  277.326685] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  277.326693] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  277.326701] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  277.326708] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  277.326715] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  277.326722] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  277.326729] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  277.326736] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  277.326742] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  277.326750] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  277.326757] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  277.326764] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  277.326771] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  277.326778] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  277.326785] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  277.326792] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  277.326801] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  277.326812] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  277.326820] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  277.326829] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  277.326842] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  277.330549] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  277.330564] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.330669] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  277.330675] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  277.330696] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000e0cc6ab1
[  277.330735] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330741] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330744] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330752] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330755] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330758] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330761] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330764] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330767] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  277.330778] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  277.330785] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00006cb2e1f3: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  277.330791] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  277.330795] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  277.330798] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  277.330800] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  277.330945] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  277.331447] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000d5e04e5c) mode(1)
[  277.347130] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  277.347853] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  277.348571] usb 4-1: new SuperSpeed Plus Gen 2x1 USB device number 7 us=
ing xhci_hcd
[  277.348592] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  277.349196] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  277.352455] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  277.354434] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  277.355037] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  277.355041] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  277.355645] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  277.355649] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  277.356253] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  277.356257] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  277.356558] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  277.357173] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  277.357776] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  277.358380] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  277.361282] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  277.361601] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  277.361917] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  277.366589] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  277.367913] usb 4-1: New USB device found: idVendor=3D8087, idProduct=
=3D0b40, bcdDevice=3D12.34
[  277.369128] usb 4-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[  277.369131] usb 4-1: Product: USB3.0 Hub
[  277.369133] usb 4-1: Manufacturer: Intel Corporation.
[  277.375492] hub 4-1:1.0: USB hub found
[  277.375871] hub 4-1:1.0: 4 ports detected
[  277.396544] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  277.399874] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  277.417028] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  277.419070] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  277.435607] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  277.435917] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  277.447305] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  277.447319] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  277.447336] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  277.447819] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  277.448120] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  277.448126] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  277.449053] [drm:mod_hdcp_add_display] [Link 0] > HDCP_INITIALIZED
[  277.449111] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  277.449115] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  277.449118] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  277.449122] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  277.449126] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  277.449153] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  277.450956] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  277.450966] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  277.450971] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  277.450975] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  277.450978] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  277.450982] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  277.450986] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  277.451862] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  277.466655] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  277.466668] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  277.466673] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  277.466680] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  277.466685] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  277.467216] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  277.467229] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  277.481608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  277.481614] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  277.481620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  277.481657] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  277.498684] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  277.796606] usb 3-1.4: new high-speed USB device number 11 using xhci_h=
cd
[  277.897138] usb 3-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D4206, bcdDevice=3D6.25
[  277.897965] usb 3-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[  277.897971] usb 3-1.4: Product: USB4206 Smart Hub
[  277.897974] usb 3-1.4: Manufacturer: Microchip
[  277.904043] hub 3-1.4:1.0: USB hub found
[  277.904094] hub 3-1.4:1.0: 5 ports detected
[  277.977626] usb 4-1.4: new SuperSpeed Plus Gen 2x1 USB device number 8 =
using xhci_hcd
[  277.991542] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  277.992379] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[  277.997698] usb 4-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D7206, bcdDevice=3D6.25
[  277.998921] usb 4-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[  277.998927] usb 4-1.4: Product: USB7206 Smart Hub
[  277.998930] usb 4-1.4: Manufacturer: Microchip
[  278.005240] hub 4-1.4:1.0: USB hub found
[  278.005668] hub 4-1.4:1.0: 4 ports detected
[  278.206577] usb 3-1.4.1: new high-speed USB device number 12 using xhci=
_hcd
[  278.309081] usb 3-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D4252, bcdDevice=3D2.33
[  278.312411] usb 3-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  278.312419] usb 3-1.4.1: Product: USB4206 Smart Hub
[  278.312422] usb 3-1.4.1: Manufacturer: Microchip
[  278.320420] hub 3-1.4.1:1.0: USB hub found
[  278.320511] hub 3-1.4.1:1.0: 5 ports detected
[  278.387644] usb 4-1.4.1: new SuperSpeed Plus Gen 2x1 USB device number =
9 using xhci_hcd
[  278.409237] usb 4-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D7252, bcdDevice=3D2.33
[  278.411989] usb 4-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  278.411997] usb 4-1.4.1: Product: USB7206 Smart Hub
[  278.412000] usb 4-1.4.1: Manufacturer: Microchip
[  278.420856] hub 4-1.4.1:1.0: USB hub found
[  278.421214] hub 4-1.4.1:1.0: 4 ports detected
[  278.529903] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  279.177624] usb 4-1.4.3: new SuperSpeed Plus Gen 2x1 USB device number =
10 using xhci_hcd
[  279.199292] usb 4-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D7216, bcdDevice=3D2.43
[  279.200974] usb 4-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  279.200984] usb 4-1.4.3: Product: USB7216 Smart Hub
[  279.200988] usb 4-1.4.3: Manufacturer: Microchip
[  279.209913] hub 4-1.4.3:1.0: USB hub found
[  279.210232] hub 4-1.4.3:1.0: 3 ports detected
[  279.276678] usb 3-1.4.1.5: new high-speed USB device number 14 using xh=
ci_hcd
[  279.319930] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  279.379545] usb 3-1.4.1.5: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[  279.384878] usb 3-1.4.1.5: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[  279.384885] usb 3-1.4.1.5: Product: USB2 Controller Hub
[  279.384888] usb 3-1.4.1.5: Manufacturer: Microchip Tech
[  279.456653] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  279.456668] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  279.456682] usb 3-1.4.3: new high-speed USB device number 15 using xhci=
_hcd
[  279.559303] usb 3-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D4216, bcdDevice=3D2.43
[  279.562195] usb 3-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  279.562203] usb 3-1.4.3: Product: USB4216 Smart Hub
[  279.562206] usb 3-1.4.3: Manufacturer: Microchip
[  279.572448] hub 3-1.4.3:1.0: USB hub found
[  279.572541] hub 3-1.4.3:1.0: 4 ports detected
[  279.637886] usb 4-1.4.2: new SuperSpeed USB device number 11 using xhci=
_hcd
[  279.659086] usb 4-1.4.2: New USB device found: idVendor=3D0bda, idProdu=
ct=3D8156, bcdDevice=3D31.10
[  279.661574] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 2 interface 0 altsetting 0 ep 0x83: setting to 16
[  279.662779] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 3 interface 0 altsetting 0 ep 0x83: setting to 16
[  279.665084] usb 4-1.4.2: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D6
[  279.665092] usb 4-1.4.2: Product: USB 10/100/1G/2.5G LAN
[  279.665095] usb 4-1.4.2: Manufacturer: Realtek
[  279.665098] usb 4-1.4.2: SerialNumber: 0113000001
[  279.736573] usb 3-1.4.5: new high-speed USB device number 16 using xhci=
_hcd
[  279.837243] usb 3-1.4.5: New USB device found: idVendor=3D0424, idProdu=
ct=3D7260, bcdDevice=3D6.25
[  279.838003] usb 3-1.4.5: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  279.838010] usb 3-1.4.5: Product: USB2 Controller Hub
[  279.838014] usb 3-1.4.5: Manufacturer: Microchip Tech
[  279.857547] hid-generic 0003:0424:7260.0007: hiddev98,hidraw5: USB HID =
v1.10 Device [Microchip Tech USB2 Controller Hub] on usb-0000:70:00.0-1.4.=
5/input1
[  279.921009] r8152-cfgselector 4-1.4.2: reset SuperSpeed USB device numb=
er 11 using xhci_hcd
[  280.112601] r8152 4-1.4.2:1.0 enp112s0u1u4u2: renamed from eth0
[  280.286717] usb 3-1.4.3.4: new high-speed USB device number 17 using xh=
ci_hcd
[  280.390825] usb 3-1.4.3.4: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[  280.399010] usb 3-1.4.3.4: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[  280.399018] usb 3-1.4.3.4: Product: USB2 Controller Hub
[  280.399021] usb 3-1.4.3.4: Manufacturer: Microchip Tech
[  320.366871] PM: suspend entry (deep)
[  320.388835] Filesystems sync: 0.021 seconds
[  320.394846] Freezing user space processes
[  320.395599] Freezing user space processes completed (elapsed 0.000 seco=
nds)
[  320.395606] OOM killer disabled.
[  320.395608] Freezing remaining freezable tasks
[  320.396726] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[  320.396750] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[  320.400339] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[  320.400347] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[  320.403401] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  320.403412] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x0000000020fcb458
[  320.403423] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  320.403529] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  320.403551] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  320.403607] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  320.403611] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  320.403613] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  320.403617] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  320.403620] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  320.403629] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  320.403636] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  320.409392] queueing ieee80211 work while going to suspend
[  320.416936] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[  320.416952] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  320.416956] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  320.416969] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  320.425643] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  320.427272] ata2.00: Entering standby power mode
[  320.433605] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 6ms in optc314_disable_crtc line:141
[  320.433618] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[  320.433653] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  320.496207] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  320.496222] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  320.496905] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[  320.497091] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  320.497497] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[  320.497514] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  320.497523] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  320.497529] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000004bb5b50c) mode(1)
[  320.497538] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  320.497542] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  320.497545] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  320.498832] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  320.498842] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  320.498848] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  320.498851] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  320.498855] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  320.498861] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  320.498916] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  320.516017] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  320.536057] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  321.759022] PM: suspend devices took 1.360 seconds
[  321.864933] thunderbolt 0000:71:00.0: suspending...
[  321.864937] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  321.865425] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[  321.865893] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  321.865951] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[  321.866371] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[  321.866879] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[  321.867297] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[  321.867301] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  321.867535] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  321.867668] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  321.867722] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[  321.867858] thunderbolt 0000:71:00.0: 0: suspending switch
[  321.867861] thunderbolt 0000:71:00.0: 1: suspending switch
[  321.867863] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  321.868514] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  321.869756] thunderbolt 0000:71:00.0: suspend finished
[  321.869758] thunderbolt 0000:71:00.0: stopping RX ring 0
[  321.869763] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  321.869780] thunderbolt 0000:71:00.0: stopping TX ring 0
[  321.869785] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  321.869797] thunderbolt 0000:71:00.0: control channel stopped
[  322.073348] ACPI: PM: Preparing to enter system sleep state S3
[  322.383925] ACPI: PM: Saving platform NVS memory
[  322.384397] Disabling non-boot CPUs ...
[  322.386504] smpboot: CPU 15 is now offline
[  322.388665] smpboot: CPU 14 is now offline
[  322.390786] smpboot: CPU 13 is now offline
[  322.392743] smpboot: CPU 12 is now offline
[  322.394659] smpboot: CPU 11 is now offline
[  322.396524] smpboot: CPU 10 is now offline
[  322.398378] smpboot: CPU 9 is now offline
[  322.400356] smpboot: CPU 8 is now offline
[  322.400735] Spectre V2 : Update user space SMT mitigation: STIBP off
[  322.402247] smpboot: CPU 7 is now offline
[  322.404131] smpboot: CPU 6 is now offline
[  322.406295] smpboot: CPU 5 is now offline
[  322.408174] smpboot: CPU 4 is now offline
[  322.409965] smpboot: CPU 3 is now offline
[  322.411743] smpboot: CPU 2 is now offline
[  322.413595] smpboot: CPU 1 is now offline
[  322.414656] ACPI: PM: Low-level resume complete
[  322.414686] ACPI: PM: Restoring platform NVS memory
[  322.416776] AMD-Vi: Virtual APIC enabled
[  322.494026] AMD-Vi: Virtual APIC enabled
[  322.494073] LVT offset 0 assigned for vector 0x400
[  322.494652] Enabling non-boot CPUs ...
[  322.494693] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  322.497746] CPU1 is up
[  322.497767] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  322.500454] CPU2 is up
[  322.500471] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  322.503168] CPU3 is up
[  322.503185] smpboot: Booting Node 0 Processor 4 APIC 0x8
[  322.505908] CPU4 is up
[  322.505925] smpboot: Booting Node 0 Processor 5 APIC 0xa
[  322.508617] CPU5 is up
[  322.508634] smpboot: Booting Node 0 Processor 6 APIC 0xc
[  322.511478] CPU6 is up
[  322.511494] smpboot: Booting Node 0 Processor 7 APIC 0xe
[  322.514247] CPU7 is up
[  322.514263] smpboot: Booting Node 0 Processor 8 APIC 0x1
[  322.516422] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  322.517089] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[  322.517120] CPU8 is up
[  322.517145] smpboot: Booting Node 0 Processor 9 APIC 0x3
[  322.519272] Spurious APIC interrupt (vector 0xFF) on CPU#9, should neve=
r happen.
[  322.519876] CPU9 is up
[  322.519893] smpboot: Booting Node 0 Processor 10 APIC 0x5
[  322.522022] Spurious APIC interrupt (vector 0xFF) on CPU#10, should nev=
er happen.
[  322.522666] CPU10 is up
[  322.522682] smpboot: Booting Node 0 Processor 11 APIC 0x7
[  322.524811] Spurious APIC interrupt (vector 0xFF) on CPU#11, should nev=
er happen.
[  322.525420] CPU11 is up
[  322.525438] smpboot: Booting Node 0 Processor 12 APIC 0x9
[  322.527572] Spurious APIC interrupt (vector 0xFF) on CPU#12, should nev=
er happen.
[  322.528332] CPU12 is up
[  322.528349] smpboot: Booting Node 0 Processor 13 APIC 0xb
[  322.530479] Spurious APIC interrupt (vector 0xFF) on CPU#13, should nev=
er happen.
[  322.531128] CPU13 is up
[  322.531144] smpboot: Booting Node 0 Processor 14 APIC 0xd
[  322.533275] Spurious APIC interrupt (vector 0xFF) on CPU#14, should nev=
er happen.
[  322.533933] CPU14 is up
[  322.533950] smpboot: Booting Node 0 Processor 15 APIC 0xf
[  322.536083] Spurious APIC interrupt (vector 0xFF) on CPU#15, should nev=
er happen.
[  322.536882] CPU15 is up
[  322.539285] ACPI: PM: Waking up from system sleep state S3
[  322.973795] thunderbolt 0000:71:00.0: control channel starting...
[  322.973799] thunderbolt 0000:71:00.0: starting TX ring 0
[  322.973807] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  322.973810] thunderbolt 0000:71:00.0: starting RX ring 0
[  322.973817] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  322.973824] thunderbolt 0000:71:00.0: resuming...
[  322.973826] thunderbolt 0000:71:00.0: 0: resuming switch
[  322.973828] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[  322.973928] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  322.974842] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  322.975005] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  322.975810] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  322.975816] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  322.978298] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  322.978378] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  322.978458] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  322.978625] thunderbolt 0000:71:00.0: 1: resuming switch
[  322.978728] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[  322.978931] thunderbolt 0000:71:00.0: 1: link: USB4
[  322.978934] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  322.979141] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  322.979193] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[  322.979246] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  322.979250] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  322.981436] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  322.982219] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[  322.983701] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  322.983807] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  322.983813] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  322.984143] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[  322.984586] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  322.985801] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[  322.986312] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  322.987665] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  322.988401] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  322.988404] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  322.988407] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  322.988494] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x5efc000=
0
[  322.988497] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000092c=
1
[  322.988499] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[  322.988856] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x9=
2c15efc
[  322.989719] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  322.990653] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  322.990656] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[  322.990785] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[  322.990918] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  322.991411] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  322.991842] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  322.991995] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  322.991997] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  322.992000] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  322.992003] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  322.992006] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  322.992008] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  322.992209] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  322.992212] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  322.992214] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  322.992217] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  322.992219] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  322.992222] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  322.992281] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  322.992284] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  322.992394] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  322.992396] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  322.992399] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  322.992401] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  322.992404] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  322.992406] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  322.992618] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  322.992620] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  322.992622] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  322.992625] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  322.992627] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  322.992629] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  322.992728] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  322.992903] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  322.992906] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[  322.993042] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[  322.993307] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  322.993462] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  322.993464] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 9
[  322.993466] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  322.993469] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  322.993471] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  322.993474] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  322.993676] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  322.993679] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
9 Out HopID: 8
[  322.993681] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  322.993684] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  322.993686] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  322.993689] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  322.993756] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  322.993758] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  322.993860] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  322.993862] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 9
[  322.993865] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  322.993867] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  322.993869] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  322.993872] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  322.994080] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  322.994083] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
6 Out HopID: 8
[  322.994085] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  322.994088] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  322.994090] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  322.994093] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  322.994188] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  322.994337] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[  323.096157] thunderbolt 0000:71:00.0: resume finished
[  323.096215] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[  323.096243] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  323.096384] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  323.096391] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  323.096393] thunderbolt 0000:71:00.0: no suitable DP IN adapter availab=
le, not tunneling
[  323.096403] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[  323.096409] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[  323.096413] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  323.254449] pci 0000:00:00.0: enhanced atomics disabled
[  323.256046] nvme nvme0: D3 entry latency set to 10 seconds
[  323.256374] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  323.256719] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[  323.256747] amdgpu 0000:72:00.0: PSP is resuming...
[  323.260685] nvme nvme0: 16/0/0 default/read/poll queues
[  323.280844] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[  323.578444] ata3: SATA link down (SStatus 0 SControl 300)
[  323.578510] ata4: SATA link down (SStatus 0 SControl 300)
[  323.578537] ata1: SATA link down (SStatus 0 SControl 300)
[  323.735855] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  323.742519] sd 1:0:0:0: [sda] Starting disk
[  323.749257] ata2.00: configured for UDMA/133
[  323.908254] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[  323.916730] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[  323.916733] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[  323.916736] amdgpu 0000:72:00.0: SMU is resuming...
[  323.942312] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  323.949918] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[  323.949936] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[  323.950094] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.950737] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.951377] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.952021] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.952666] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.953313] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.953959] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.954606] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.955252] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.955855] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.956502] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.957148] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.957795] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.958441] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.959088] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.959734] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.960381] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.961027] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.961674] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.962320] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.962967] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.963613] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.964260] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.964906] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.965553] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.966200] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.966847] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.967493] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.968140] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.968786] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.969433] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.970079] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.970083] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  323.970090] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D -5)
[  323.970095] amdgpu 0000:72:00.0: [drm] *ERROR* lttpr_caps phy_repeater_=
cnt is 0x0, forcing it to 0x80.
[  323.970097] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] lttpr_caps=
 forced phy_repeater_cnt =3D 128
[  323.970103] amdgpu 0000:72:00.0: [drm] *ERROR* LTTPR count is nonzero b=
ut invalid lane count reported. Assuming no LTTPR present.
[  323.970105] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 0
[  323.970142] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.970789] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.971436] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.972082] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.972729] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.973375] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.974022] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.974668] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.975315] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.975961] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.976607] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.977254] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.977900] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.978547] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.979187] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.979828] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.980468] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.981108] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.981749] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.982389] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.983029] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.983670] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.984310] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.984950] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.985591] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.986232] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.986872] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.987512] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.988153] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.988793] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.989433] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.990074] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:4
[  323.990077] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  323.990081] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D -5)
[  323.990344] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[  323.990359] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  323.990366] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  323.990372] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[  323.990378] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  323.990383] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  323.990388] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[  323.990393] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  323.990398] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  323.990403] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[  323.990408] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0063284c54 edid same=3D0
[  323.990413] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D0
[  323.990418] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: dc_sink didn't change.
[  323.990437] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990451] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990455] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  323.990460] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  323.990465] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[  323.990476] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990489] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990493] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  323.990497] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  323.990502] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[  323.990514] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990526] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990530] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  323.990535] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  323.990540] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[  323.990551] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990564] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  323.990568] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  323.990572] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  323.990577] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[  323.990676] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  323.990692] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  323.990810] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  323.990819] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  323.990843] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x000000002118aca2
[  323.990888] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990896] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990904] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990908] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990911] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990914] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990918] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990921] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  323.990930] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  323.990936] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
00006cb2e1f3: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  323.990941] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  323.990945] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  323.990948] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  323.991048] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  323.991064] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  323.991070] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[  323.991074] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[  323.991078] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[  323.991106] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  323.991110] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[  323.991127] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[  323.991130] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[  323.991146] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[  323.991149] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[  323.991166] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[  323.991169] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[  323.992981] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[  323.992987] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[  323.992993] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[  323.992998] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  324.041595] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000d5e04e5c) mode(1)
[  324.058347] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  324.058350] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  324.058353] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  324.058356] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  324.058359] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  324.058384] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  324.059593] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  324.059597] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[  324.059600] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  324.059603] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.059606] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[  324.059609] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  324.059612] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.059614] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[  324.059617] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  324.059620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.059622] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  324.059625] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  324.059628] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.059630] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  324.059633] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  324.059636] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[  324.059639] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  324.059642] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.059644] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[  324.059647] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  324.059650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.059652] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[  324.059655] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  324.059658] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.059660] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[  324.059663] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  324.059666] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.076228] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  324.076239] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  324.076243] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  324.076248] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  324.076253] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  324.076776] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  324.076787] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  324.091702] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  324.091707] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  324.091738] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091743] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091746] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091748] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091751] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091754] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091757] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091760] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  324.091765] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[  324.091782] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  324.091809] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[  324.091811] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[  324.091813] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[  324.091814] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[  324.091816] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[  324.091817] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[  324.091819] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[  324.091820] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[  324.091822] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[  324.091823] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[  324.091825] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  324.091826] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[  324.091828] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[  324.091830] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[  324.094113] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  324.094190] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094194] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094197] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094208] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094211] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094214] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094217] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.094242] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  324.094246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  324.094250] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.094254] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  324.094258] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  324.094265] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  324.145457] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[  324.145466] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  324.145470] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  324.145479] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  324.175311] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  324.175325] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  324.175330] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  324.175334] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  324.175339] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  324.175343] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  324.175352] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from connected to disconnected
[  324.175356] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] disconnected
[  324.175360] amdgpu 0000:72:00.0: [drm:drm_edid_connector_update] [CONNE=
CTOR:456:DP-2] EDID changed, epoch counter 7
[  324.175374] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  324.175378] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  324.175382] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  324.175386] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  324.175390] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  324.175394] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  324.175398] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  324.175401] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  324.175405] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] No conn=
ectors reported connected with modes
[  324.175410] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  324.175414] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  324.175419] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  324.175423] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? no
[  324.175427] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  324.175431] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  324.175435] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  324.175439] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  324.175445] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  324.175450] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  324.175517] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  324.175531] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x000000005431a07c
[  324.175547] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175552] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175555] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175559] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175563] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175567] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175570] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175574] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175578] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175581] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.175953] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  324.175984] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  324.176065] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  324.176070] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  324.176073] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  324.176078] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  324.176082] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  324.176093] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  324.176101] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  324.191690] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 6ms in mpc2_assert_idle_mpcc line:475
[  324.191703] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  324.191707] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  324.191718] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  324.208358] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 6ms in optc314_disable_crtc line:141
[  324.208372] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  324.208376] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000a3d59cce) mode(1)
[  324.208381] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  324.208383] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  324.208386] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  324.209047] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  324.209052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  324.209055] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 2 dpms: 3
[  324.209058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  324.209062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  324.209094] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  324.209098] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[  324.209101] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  324.210112] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  324.210116] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  324.210122] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  324.210125] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  324.210129] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  324.210132] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  324.210135] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  324.210137] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  324.210141] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  324.210143] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] disconnected
[  324.210147] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  324.210150] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  324.210153] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  324.210155] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  324.210158] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  324.210161] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  324.210164] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  324.210166] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  324.210169] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] No conn=
ectors reported connected with modes
[  324.210172] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  324.210175] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  324.210178] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  324.210181] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? no
[  324.210183] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  324.210186] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  324.210189] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  324.210192] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  324.210196] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  324.210199] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  324.210221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210224] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210227] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210229] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210232] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210234] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210236] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210239] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210243] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  324.210257] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  329.504279] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D0 en=3D0
[  329.504295] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[  329.504302] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[  329.504308] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[  329.508911] PM: resume devices took 6.260 seconds
[  329.509806] OOM killer enabled.
[  329.509808] Restarting tasks: Starting
[  329.510060] Restarting tasks: Done
[  329.510072] efivarfs: resyncing variable state
[  329.510081] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  329.510516] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  329.513102] efivarfs: finished resyncing variable state
[  329.534097] PM: suspend exit
[  329.543140] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543148] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543152] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543154] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543157] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543160] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543162] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543165] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543168] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543170] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.543186] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  329.550202] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550208] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550212] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550214] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550217] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550222] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550225] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550228] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550230] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  329.550245] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  329.585736] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[  329.585759] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[  329.585776] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[  329.585793] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[  329.585809] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[  329.585825] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[  329.585842] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[  329.585858] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[  329.585874] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[  329.585890] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[  329.585907] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[  329.586298] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[  329.625911] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[  329.626215] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[  329.626373] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x153de0000 size 0x2000
[  329.626401] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x153de2000 size 0x2000
[  329.626421] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x153de4000 size 0x2000
[  329.626440] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x153de6000 size 0x2000
[  329.626457] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[  329.626475] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Res=
ume done ret 0
[  335.156542] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[  335.215925] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[  335.235914] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[  342.654011] r8169 0000:05:00.0 enp5s0: Link is Down
[  345.166880] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  345.166906] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  355.618543] r8169 0000:05:00.0 enp5s0: Link is Down
[  358.015976] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  358.015999] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  366.066618] r8169 0000:05:00.0 enp5s0: Link is Down
[  368.463946] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  368.463972] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  378.999610] r8169 0000:05:00.0 enp5s0: Link is Down
[  381.376077] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  381.376104] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  391.932711] r8169 0000:05:00.0 enp5s0: Link is Down
[  394.319640] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  394.319663] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  404.530242] r8169 0000:05:00.0 enp5s0: Link is Down
[  406.927740] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  406.927763] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  417.306068] r8169 0000:05:00.0 enp5s0: Link is Down
[  419.693021] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  419.693047] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  428.529978] r8169 0000:05:00.0 enp5s0: Link is Down
[  430.916927] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  430.916954] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  441.200926] r8169 0000:05:00.0 enp5s0: Link is Down
[  443.577393] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  443.577419] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  453.913597] r8169 0000:05:00.0 enp5s0: Link is Down
[  456.311261] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  456.311288] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  458.348076] thunderbolt 0-1: device disconnected
[  458.348420] thunderbolt 0000:71:00.0: stopping RX ring 0
[  458.348426] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  458.348439] thunderbolt 0000:71:00.0: stopping TX ring 0
[  458.348444] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  458.348455] thunderbolt 0000:71:00.0: control channel stopped
[  458.348561] thunderbolt 0000:71:00.0: freeing RX ring 0
[  458.348578] thunderbolt 0000:71:00.0: freeing TX ring 0
[  458.348593] thunderbolt 0000:71:00.0: shutdown
[  463.835854] thunderbolt 0000:71:00.0: IOMMU DMA protection is enabled
[  463.835862] thunderbolt 0000:71:00.0: total paths: 21
[  463.836247] thunderbolt 0000:71:00.0: allocating TX ring 0 of size 10
[  463.836275] thunderbolt 0000:71:00.0: allocating RX ring 0 of size 10
[  463.836301] thunderbolt 0000:71:00.0: control channel created
[  463.836305] thunderbolt 0000:71:00.0: using software connection manager
[  463.836473] thunderbolt 0000:71:00.0: created link from 0000:0f:00.0
[  463.836498] thunderbolt 0000:71:00.0: created link from 0000:0f:01.0
[  463.836585] thunderbolt 0000:71:00.0: NHI initialized, starting thunder=
bolt
[  463.836587] thunderbolt 0000:71:00.0: control channel starting...
[  463.836589] thunderbolt 0000:71:00.0: starting TX ring 0
[  463.836596] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  463.836600] thunderbolt 0000:71:00.0: starting RX ring 0
[  463.836607] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  463.836614] thunderbolt 0000:71:00.0: security level set to user
[  463.837124] thunderbolt 0000:71:00.0: current switch config:
[  463.837126] thunderbolt 0000:71:00.0:  USB4 Switch: 174c:2428 (Revision=
: 0, TB Version: 32)
[  463.837129] thunderbolt 0000:71:00.0:   Max Port Number: 11
[  463.837131] thunderbolt 0000:71:00.0:   Config:
[  463.837133] thunderbolt 0000:71:00.0:    Upstream Port Number: 5 Depth:=
 0 Route String: 0x0 Enabled: 1, PlugEventsDelay: 255ms
[  463.837135] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[  463.838958] thunderbolt 0000:71:00.0: initializing Switch at 0x0 (depth=
: 0, up port: 5)
[  463.841277] thunderbolt 0000:71:00.0: 0: credit allocation parameters:
[  463.841283] thunderbolt 0000:71:00.0: 0:  USB3: 64
[  463.841287] thunderbolt 0000:71:00.0: 0:  DP AUX: 2
[  463.841290] thunderbolt 0000:71:00.0: 0:  DP main: 0
[  463.841293] thunderbolt 0000:71:00.0: 0:  PCIe: 64
[  463.841295] thunderbolt 0000:71:00.0: 0:  DMA: 32
[  463.843457] thunderbolt 0000:71:00.0: 0: DROM version: 1
[  463.844071] thunderbolt 0000:71:00.0: 0: uid: 0x5a447f00174c872d
[  463.844748] thunderbolt 0000:71:00.0:  Port 1: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  463.844753] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  463.844756] thunderbolt 0000:71:00.0:   Max counters: 7
[  463.844759] thunderbolt 0000:71:00.0:   NFC Credits: 0x4ae00000
[  463.844761] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  463.845373] thunderbolt 0000:71:00.0:  Port 2: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  463.845377] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  463.845379] thunderbolt 0000:71:00.0:   Max counters: 7
[  463.845381] thunderbolt 0000:71:00.0:   NFC Credits: 0x8ae00000
[  463.845384] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  463.846051] thunderbolt 0000:71:00.0:  Port 3: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  463.846054] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  463.846056] thunderbolt 0000:71:00.0:   Max counters: 7
[  463.846059] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[  463.846061] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  463.846666] thunderbolt 0000:71:00.0:  Port 4: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[  463.846669] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[  463.846672] thunderbolt 0000:71:00.0:   Max counters: 7
[  463.846674] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[  463.846676] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[  463.846820] thunderbolt 0000:71:00.0:  Port 5: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: NHI (0x2))
[  463.846823] thunderbolt 0000:71:00.0:   Max hop id (in/out): 20/27
[  463.846825] thunderbolt 0000:71:00.0:   Max counters: 0
[  463.846828] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  463.846830] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  463.846966] thunderbolt 0000:71:00.0:  Port 6: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[  463.846970] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  463.846972] thunderbolt 0000:71:00.0:   Max counters: 1
[  463.846974] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  463.846977] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  463.847122] thunderbolt 0000:71:00.0:  Port 7: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[  463.847125] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  463.847128] thunderbolt 0000:71:00.0:   Max counters: 1
[  463.847130] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  463.847132] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  463.847268] thunderbolt 0000:71:00.0:  Port 8: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[  463.847272] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[  463.847274] thunderbolt 0000:71:00.0:   Max counters: 1
[  463.847276] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  463.847279] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  463.847415] thunderbolt 0000:71:00.0:  Port 9: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[  463.847418] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[  463.847421] thunderbolt 0000:71:00.0:   Max counters: 1
[  463.847423] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  463.847425] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  463.847570] thunderbolt 0000:71:00.0:  Port 10: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[  463.847573] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[  463.847575] thunderbolt 0000:71:00.0:   Max counters: 0
[  463.847578] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  463.847580] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  463.847716] thunderbolt 0000:71:00.0:  Port 11: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[  463.847720] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[  463.847722] thunderbolt 0000:71:00.0:   Max counters: 0
[  463.847724] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  463.847726] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  463.847729] thunderbolt 0000:71:00.0: 0: running quirk_stuck_pending
[  463.847736] thunderbolt 0000:71:00.0: 0:5: pending bit does not clear, =
reading it once
[  463.849415] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  463.849484] thunderbolt 0000:71:00.0: 0: TMU: current mode: bi-directio=
nal, HiFi
[  463.850666] thunderbolt 0000:71:00.0: 0: NVM version 200011.240521
[  463.850851] thunderbolt 0000:71:00.0: 0: TMU: mode change bi-directiona=
l, HiFi -> uni-directional, LowRes requested
[  463.851147] thunderbolt 0000:71:00.0: 0: TMU: mode set to: uni-directio=
nal, LowRes
[  463.851355] thunderbolt 0000:71:00.0: 0: resetting
[  463.852348] thunderbolt 0000:71:00.0: acking hot unplug event on 0:1
[  463.855163] usb 3-1: USB disconnect, device number 10
[  463.855168] usb 3-1.4: USB disconnect, device number 11
[  463.855170] usb 3-1.4.1: USB disconnect, device number 12
[  463.855173] usb 3-1.4.1.5: USB disconnect, device number 14
[  463.869783] usb 3-1.4.3: USB disconnect, device number 15
[  463.869790] usb 3-1.4.3.4: USB disconnect, device number 17
[  463.882470] usb 3-1.4.5: USB disconnect, device number 16
[  463.882515] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  463.882891] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  463.882929] thunderbolt 0000:71:00.0: 0:1: got unplug event for disconn=
ected port, ignoring
[  463.903110] usb 4-1: USB disconnect, device number 7
[  463.903116] usb 4-1.4: USB disconnect, device number 8
[  463.903120] usb 4-1.4.1: USB disconnect, device number 9
[  463.908287] r8152-cfgselector 4-1.4.2: USB disconnect, device number 11
[  463.908701] r8152 4-1.4.2:1.0 enp112s0u1u4u2: Stop submitting intr, sta=
tus -108
[  464.088191] usb 4-1.4.3: USB disconnect, device number 10
[  466.710600] r8169 0000:05:00.0 enp5s0: Link is Down
[  466.769962] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  466.770016] thunderbolt 0000:71:00.0: 0:1: hotplug: scanning
[  466.770996] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  466.771554] thunderbolt 0000:71:00.0: current switch config:
[  466.771561] thunderbolt 0000:71:00.0:  USB4 Switch: 8087:b26 (Revision:=
 3, TB Version: 32)
[  466.771565] thunderbolt 0000:71:00.0:   Max Port Number: 19
[  466.771568] thunderbolt 0000:71:00.0:   Config:
[  466.771570] thunderbolt 0000:71:00.0:    Upstream Port Number: 1 Depth:=
 0 Route String: 0x0 Enabled: 0, PlugEventsDelay: 10ms
[  466.771573] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[  466.773605] thunderbolt 0000:71:00.0: initializing Switch at 0x1 (depth=
: 1, up port: 1)
[  466.773760] thunderbolt 0000:71:00.0: 1: link: USB4
[  466.773763] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  466.775575] thunderbolt 0000:71:00.0: 1: credit allocation parameters:
[  466.775578] thunderbolt 0000:71:00.0: 1:  USB3: 14
[  466.775581] thunderbolt 0000:71:00.0: 1:  DP AUX: 1
[  466.775583] thunderbolt 0000:71:00.0: 1:  DP main: 18
[  466.775585] thunderbolt 0000:71:00.0: 1:  PCIe: 32
[  466.775617] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  466.779431] thunderbolt 0000:71:00.0: 1: DROM version: 1
[  466.779771] thunderbolt 0000:71:00.0: 1: uid: 0x643a0900808732fc
[  466.780191] thunderbolt 0000:71:00.0:  Port 1: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  466.780195] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  466.780198] thunderbolt 0000:71:00.0:   Max counters: 16
[  466.780200] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[  466.780203] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  466.780690] thunderbolt 0000:71:00.0:  Port 2: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  466.780694] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  466.780696] thunderbolt 0000:71:00.0:   Max counters: 16
[  466.780698] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[  466.780701] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  466.780961] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[  466.781952] thunderbolt 0000:71:00.0:  Port 3: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  466.781955] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  466.781958] thunderbolt 0000:71:00.0:   Max counters: 16
[  466.781961] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[  466.781963] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  466.782420] thunderbolt 0000:71:00.0:  Port 4: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[  466.782424] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[  466.782427] thunderbolt 0000:71:00.0:   Max counters: 16
[  466.782429] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[  466.782432] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[  466.782435] thunderbolt 0000:71:00.0: 1:5: disabled by eeprom
[  466.782437] thunderbolt 0000:71:00.0: 1:6: disabled by eeprom
[  466.782440] thunderbolt 0000:71:00.0: 1:7: disabled by eeprom
[  466.782443] thunderbolt 0000:71:00.0: 1:8: disabled by eeprom
[  466.782529] thunderbolt 0000:71:00.0:  Port 9: 8086:b26 (Revision: 3, T=
B Version: 1, Type: PCIe (0x100102))
[  466.782533] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  466.782536] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.782538] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[  466.782541] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.782636] thunderbolt 0000:71:00.0:  Port 10: 8086:b26 (Revision: 3, =
TB Version: 1, Type: PCIe (0x100101))
[  466.782640] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  466.782643] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.782645] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[  466.782648] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.782651] thunderbolt 0000:71:00.0: 1:11: disabled by eeprom
[  466.782653] thunderbolt 0000:71:00.0: 1:12: disabled by eeprom
[  466.782824] thunderbolt 0000:71:00.0:  Port 13: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[  466.782827] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[  466.782830] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.782832] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  466.782834] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.783026] thunderbolt 0000:71:00.0:  Port 14: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[  466.783029] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[  466.783032] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.783034] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  466.783036] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.783287] thunderbolt 0000:71:00.0:  Port 15: 8086:b26 (Revision: 1, =
TB Version: 1, Type: Inactive (0x0))
[  466.783290] thunderbolt 0000:71:00.0:   Max hop id (in/out): 0/0
[  466.783293] thunderbolt 0000:71:00.0:   Max counters: 0
[  466.783295] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[  466.783297] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[  466.783391] thunderbolt 0000:71:00.0:  Port 16: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200102))
[  466.783394] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  466.783396] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.783399] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  466.783401] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.783489] thunderbolt 0000:71:00.0:  Port 17: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[  466.783492] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  466.783494] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.783497] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  466.783499] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.783594] thunderbolt 0000:71:00.0:  Port 18: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[  466.783597] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  466.783600] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.783602] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  466.783604] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.783693] thunderbolt 0000:71:00.0:  Port 19: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[  466.783696] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[  466.783699] thunderbolt 0000:71:00.0:   Max counters: 2
[  466.783701] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[  466.783703] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[  466.783706] thunderbolt 0000:71:00.0: 1: running quirk_dp_credit_alloca=
tion
[  466.783793] thunderbolt 0000:71:00.0: 1: current link speed 20.0 Gb/s
[  466.783796] thunderbolt 0000:71:00.0: 1: current link width symmetric, =
single lane
[  466.784039] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 174
[  466.784082] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[  466.786173] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  466.786262] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  466.787198] thunderbolt 0-1: new device found, vendor=3D0xd4 device=3D0=
xc052
[  466.787202] thunderbolt 0-1: DELL U3225QE
[  466.787370] thunderbolt 0000:71:00.0: 1: NVM version 44.83
[  466.787829] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  466.788907] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[  466.789427] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  466.790547] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 174
[  466.790595] thunderbolt 0000:71:00.0: 1:1: total credits changed 60 -> =
120
[  466.790640] thunderbolt 0000:71:00.0: 1:2: total credits changed 60 -> =
0
[  466.790743] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  466.792626] thunderbolt 0000:71:00.0: 0:1: reading NVM authentication s=
tatus of retimers
[  466.996663] thunderbolt 0000:71:00.0: 0:1: disabling sideband transacti=
ons
[  467.099144] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  467.099149] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  467.099152] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  467.099265] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x9ce6800=
0
[  467.099269] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x0022202=
d
[  467.099272] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x03e8000=
0
[  467.099612] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x2=
2202d9ce6
[  467.100340] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  467.102017] thunderbolt 0000:71:00.0: 1:1: reading NVM authentication s=
tatus of retimers
[  467.195999] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  467.306400] thunderbolt 0000:71:00.0: 1:1: disabling sideband transacti=
ons
[  467.409694] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  467.409846] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  467.409891] thunderbolt 0000:71:00.0: 1:16: available bandwidth for new=
 USB3 tunnel 36000/36000 Mb/s
[  467.410003] thunderbolt 0000:71:00.0: 1:16: maximum required bandwidth =
for USB3 tunnel 9000 Mb/s
[  467.410011] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  467.410015] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  467.410466] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  467.410875] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  467.411011] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  467.411014] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  467.411018] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  467.411021] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  467.411024] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  467.411027] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.411199] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  467.411202] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  467.411205] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  467.411208] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  467.411211] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  467.411215] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.411265] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  467.411268] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  467.411358] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  467.411361] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  467.411364] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  467.411368] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  467.411371] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  467.411374] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  467.411587] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  467.411590] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  467.411593] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  467.411596] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  467.411599] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  467.411602] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.411692] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  467.411877] thunderbolt 0000:71:00.0: 1:3: is unplugged (state: 7)
[  467.411971] thunderbolt 0000:71:00.0: 1:13: DP adapter HPD set, queuing=
 hotplug
[  467.412110] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  467.412265] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  467.412442] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  467.412446] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 9
[  467.412449] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  467.412451] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  467.412454] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  467.412456] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.412649] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  467.412651] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
9 Out HopID: 8
[  467.412654] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  467.412656] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  467.412658] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  467.412660] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.412729] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  467.412733] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  467.412864] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  467.412868] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 9
[  467.412870] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  467.412873] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  467.412875] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  467.412877] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.413097] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  467.413103] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
6 Out HopID: 8
[  467.413107] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  467.413110] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  467.413113] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  467.413117] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.413207] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  467.413358] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  467.413365] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[  467.413371] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[  467.413376] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  467.413542] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  467.413546] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  467.413622] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  467.413693] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  467.414065] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  467.414068] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  467.414513] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  467.414913] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  467.415129] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  467.415172] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  467.415285] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  467.415328] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  467.415369] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  467.415375] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  467.415866] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  467.415869] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  467.416012] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  467.416015] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  467.416195] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  467.416198] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 10
[  467.416200] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  467.416203] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  467.416205] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  467.416207] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  467.416372] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  467.416374] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 9
[  467.416376] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  467.416379] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  467.416381] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  467.416383] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.416440] thunderbolt 0000:71:00.0: Video path activation complete
[  467.416442] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  467.416572] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  467.416574] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 11
[  467.416577] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  467.416579] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  467.416581] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[  467.416583] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  467.416749] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  467.416751] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 13 Out HopID: 8
[  467.416753] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  467.416755] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  467.416757] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  467.416759] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.416815] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  467.416817] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  467.416926] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  467.416928] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  467.416930] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  467.416932] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  467.416934] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  467.416936] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  467.417120] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  467.417122] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 10 Out HopID: 8
[  467.417124] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  467.417126] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  467.417128] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  467.417130] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  467.417214] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  467.417544] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  467.417595] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  467.417597] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  467.442800] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  467.496947] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  467.496959] [drm:reset_connection] [Link 0] > HDCP_UNINITIALIZED
[  467.513833] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  467.513847] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  467.513854] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  467.514479] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  467.515162] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  467.515167] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  467.515171] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  467.515778] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  467.516371] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.517575] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.518496] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  467.518780] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.519986] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.521191] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.522396] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.523602] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.524810] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.526016] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.527221] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.528427] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.529632] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.530837] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.532042] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.533255] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.534460] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.535665] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.536871] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.538076] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.539281] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.540486] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.541691] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.542895] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.544101] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.545306] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.546511] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.547716] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.548921] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.550126] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.551331] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.552537] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.553741] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  467.553746] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  467.553751] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  467.554384] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  467.555110] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  467.555708] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  467.563269] usb 3-1: new high-speed USB device number 18 using xhci_hcd
[  467.593762] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  467.593900] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  467.593974] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  467.593982] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  467.594192] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  467.594481] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  467.594526] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  467.594768] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  467.594772] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/18720 Mb/s
[  467.594777] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  467.595359] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  467.595376] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  467.595733] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  467.595737] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  467.595739] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  467.595815] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  467.595817] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  467.595966] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  467.596693] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  467.597283] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  467.597877] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  467.597882] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  467.598480] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  467.599209] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  467.599842] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  467.600438] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  467.601298] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  467.601303] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  467.601307] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  467.601311] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  467.601907] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  467.602503] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  467.603116] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  467.603707] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  467.604312] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  467.604910] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  467.605501] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  467.606093] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  467.606691] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  467.607288] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  467.607602] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  467.607607] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  467.607946] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  467.608543] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  467.608546] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  467.639780] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  467.639793] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  467.639801] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  467.639807] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  467.639814] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  467.639820] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  467.639832] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  467.639837] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  467.640441] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  467.641075] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  467.641666] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  467.641669] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  467.641674] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  467.641678] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  467.641681] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  467.641686] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  467.641690] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000297c1506 is now Connected prev_sink=3D000000000=
0000000 edid same=3D0
[  467.642752] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  467.642759] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  467.646013] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  467.648084] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  467.648688] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  467.648692] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  467.649295] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  467.649300] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  467.649606] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  467.650220] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  467.650823] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  467.651427] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  467.654319] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  467.654636] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  467.654952] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  467.655268] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  467.659948] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  467.689983] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  467.693332] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  467.710592] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  467.712625] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  467.729247] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  467.729558] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  467.743979] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  467.743993] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  467.746094] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  467.746693] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  467.746701] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  467.747250] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D1
[  467.747258] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000297c1506
[  467.747271] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  467.747279] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  467.747286] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  467.747293] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  467.747299] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  467.747306] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  467.747914] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  467.747919] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  467.747924] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  467.747929] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  467.747933] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  467.747938] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  467.747942] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  467.747948] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  467.747952] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  467.747956] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  467.747959] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  467.747967] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[  467.747989] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  467.747993] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  467.748001] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  467.748006] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  467.748010] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  467.748013] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  467.748017] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  467.748020] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  467.748023] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  467.748026] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from disconnected to connected
[  467.748200] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  467.748205] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  467.748210] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  467.748214] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  467.748219] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  467.748224] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  467.748229] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  467.748233] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  467.748236] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  467.748266] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.748286] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.748422] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.748436] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  467.748440] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.748527] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.748540] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  467.748544] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.748650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.748666] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  467.748670] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.748766] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.748780] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  467.748784] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.748877] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.748890] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  467.748894] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.749005] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749016] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  467.749020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.749116] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749128] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.749222] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749234] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.749328] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749340] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.749434] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749445] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.749537] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749549] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.749654] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749668] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  467.749758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749770] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  467.749847] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749859] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  467.749927] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.749936] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750004] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750013] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750091] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750103] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750166] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750173] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750239] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750246] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750314] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750322] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750388] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750396] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750462] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750469] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750535] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750543] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750616] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750682] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750689] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  467.750767] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750779] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  467.750856] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750867] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  467.750945] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.750956] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  467.751033] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751045] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  467.751122] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751134] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  467.751211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751222] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  467.751299] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751312] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  467.751374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751381] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  467.751447] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751454] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  467.751513] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751520] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  467.751599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  467.751688] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751700] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  467.751771] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751783] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  467.751855] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751867] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  467.751925] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751932] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  467.751989] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.751996] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  467.752053] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.752059] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  467.752131] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.752142] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  467.752228] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.752241] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  467.752355] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.752368] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  467.752481] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.752494] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  467.752637] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.752661] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  467.752783] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  467.752791] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  467.752800] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  467.752809] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  467.752817] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  467.752825] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  467.752833] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  467.752841] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  467.752849] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  467.752857] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  467.752865] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  467.752873] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  467.752881] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  467.752889] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  467.752897] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  467.752905] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  467.752913] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  467.752921] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  467.752929] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  467.752937] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  467.752945] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  467.752952] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  467.752960] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  467.752968] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  467.752976] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  467.752984] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  467.753011] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  467.753021] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  467.753029] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  467.753037] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  467.753045] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  467.753053] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  467.753061] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  467.753069] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  467.753077] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  467.753085] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  467.753093] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  467.753101] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  467.753109] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  467.753116] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  467.753125] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  467.753132] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  467.753141] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  467.753149] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  467.753157] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  467.753165] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  467.753172] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  467.753180] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  467.753188] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  467.753197] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  467.753204] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  467.753212] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  467.753219] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  467.753226] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  467.753232] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  467.753239] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  467.753245] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  467.753252] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  467.753261] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  467.753268] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  467.753274] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  467.753282] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  467.753288] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  467.753295] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  467.753302] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  467.753311] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  467.753321] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  467.753329] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  467.753338] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  467.753351] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  467.758871] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  467.758886] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.758991] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  467.758997] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  467.759019] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000444af23a
[  467.759056] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759060] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759063] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759070] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759073] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759076] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759079] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759082] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759084] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  467.759095] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  467.759102] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
0000f0f33fd3: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  467.759107] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  467.759111] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  467.759114] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  467.759116] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  467.759255] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  467.760007] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000d5e04e5c) mode(1)
[  467.775667] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  467.776379] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  467.777109] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  467.777707] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  467.781000] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  467.783027] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  467.783604] usb 3-1: New USB device found: idVendor=3D1d5c, idProduct=
=3D5801, bcdDevice=3D1.01
[  467.783632] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  467.783636] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  467.784114] usb 3-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[  467.784120] usb 3-1: Product: USB2.0 Hub
[  467.784124] usb 3-1: Manufacturer: Fresco Logic, Inc.
[  467.784242] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  467.784247] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  467.784850] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  467.784855] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  467.785161] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  467.785774] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  467.786381] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  467.786984] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  467.789881] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  467.790191] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  467.790512] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  467.790605] hub 3-1:1.0: USB hub found
[  467.790655] hub 3-1:1.0: 6 ports detected
[  467.790832] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  467.795514] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  467.825318] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  467.828639] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  467.845719] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  467.847784] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  467.864569] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  467.864893] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  467.884008] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  467.884022] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  467.884039] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  467.884498] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  467.884799] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  467.884805] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  467.885733] [drm:mod_hdcp_add_display] [Link 0] > HDCP_INITIALIZED
[  467.885792] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  467.885796] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  467.885799] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  467.885803] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  467.885807] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  467.885836] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  467.887353] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  467.887362] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  467.887368] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  467.887371] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  467.887375] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  467.887378] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  467.887382] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  467.888492] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  467.894327] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  467.894333] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  467.894337] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  467.894343] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  467.894348] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  467.894873] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  467.894888] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  467.910144] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  467.910152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  467.910158] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  467.910193] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  467.914899] usb 4-1: new SuperSpeed Plus Gen 2x1 USB device number 12 u=
sing xhci_hcd
[  467.927248] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  467.935883] usb 4-1: New USB device found: idVendor=3D8087, idProduct=
=3D0b40, bcdDevice=3D12.34
[  467.937718] usb 4-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[  467.937725] usb 4-1: Product: USB3.0 Hub
[  467.937728] usb 4-1: Manufacturer: Intel Corporation.
[  467.944598] hub 4-1:1.0: USB hub found
[  467.945112] hub 4-1:1.0: 4 ports detected
[  468.343277] usb 3-1.4: new high-speed USB device number 19 using xhci_h=
cd
[  468.443787] usb 3-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D4206, bcdDevice=3D6.25
[  468.444479] usb 3-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[  468.444485] usb 3-1.4: Product: USB4206 Smart Hub
[  468.444487] usb 3-1.4: Manufacturer: Microchip
[  468.450544] hub 3-1.4:1.0: USB hub found
[  468.450599] hub 3-1.4:1.0: 5 ports detected
[  468.534287] usb 4-1.4: new SuperSpeed Plus Gen 2x1 USB device number 13=
 using xhci_hcd
[  468.555982] usb 4-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D7206, bcdDevice=3D6.25
[  468.557954] usb 4-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[  468.557960] usb 4-1.4: Product: USB7206 Smart Hub
[  468.557963] usb 4-1.4: Manufacturer: Microchip
[  468.564253] hub 4-1.4:1.0: USB hub found
[  468.564422] hub 4-1.4:1.0: 4 ports detected
[  468.680760] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  468.681597] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[  468.753384] usb 3-1.4.1: new high-speed USB device number 20 using xhci=
_hcd
[  468.855657] usb 3-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D4252, bcdDevice=3D2.33
[  468.859680] usb 3-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  468.859688] usb 3-1.4.1: Product: USB4206 Smart Hub
[  468.859691] usb 3-1.4.1: Manufacturer: Microchip
[  468.867548] hub 3-1.4.1:1.0: USB hub found
[  468.867602] hub 3-1.4.1:1.0: 5 ports detected
[  468.934584] usb 4-1.4.1: new SuperSpeed Plus Gen 2x1 USB device number =
14 using xhci_hcd
[  468.955763] usb 4-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D7252, bcdDevice=3D2.33
[  468.958283] usb 4-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  468.958289] usb 4-1.4.1: Product: USB7206 Smart Hub
[  468.958292] usb 4-1.4.1: Manufacturer: Microchip
[  468.967196] hub 4-1.4.1:1.0: USB hub found
[  468.967476] hub 4-1.4.1:1.0: 4 ports detected
[  469.076721] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  469.108018] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  469.108041] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  469.724431] usb 4-1.4.3: new SuperSpeed Plus Gen 2x1 USB device number =
15 using xhci_hcd
[  469.745538] usb 4-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D7216, bcdDevice=3D2.43
[  469.748029] usb 4-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  469.748035] usb 4-1.4.3: Product: USB7216 Smart Hub
[  469.748037] usb 4-1.4.3: Manufacturer: Microchip
[  469.757083] hub 4-1.4.3:1.0: USB hub found
[  469.757511] hub 4-1.4.3:1.0: 3 ports detected
[  469.823229] usb 3-1.4.1.5: new high-speed USB device number 22 using xh=
ci_hcd
[  469.866353] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  469.927377] usb 3-1.4.1.5: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[  469.933246] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  469.933274] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  469.934741] usb 3-1.4.1.5: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[  469.934749] usb 3-1.4.1.5: Product: USB2 Controller Hub
[  469.934752] usb 3-1.4.1.5: Manufacturer: Microchip Tech
[  470.003226] usb 3-1.4.3: new high-speed USB device number 23 using xhci=
_hcd
[  470.115489] usb 3-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D4216, bcdDevice=3D2.43
[  470.118366] usb 3-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  470.118369] usb 3-1.4.3: Product: USB4216 Smart Hub
[  470.118372] usb 3-1.4.3: Manufacturer: Microchip
[  470.127880] hub 3-1.4.3:1.0: USB hub found
[  470.127921] hub 3-1.4.3:1.0: 4 ports detected
[  470.223426] usb 4-1.4.2: new SuperSpeed USB device number 16 using xhci=
_hcd
[  470.247010] usb 4-1.4.2: New USB device found: idVendor=3D0bda, idProdu=
ct=3D8156, bcdDevice=3D31.10
[  470.249546] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 2 interface 0 altsetting 0 ep 0x83: setting to 16
[  470.250743] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 3 interface 0 altsetting 0 ep 0x83: setting to 16
[  470.252793] usb 4-1.4.2: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D6
[  470.252799] usb 4-1.4.2: Product: USB 10/100/1G/2.5G LAN
[  470.252802] usb 4-1.4.2: Manufacturer: Realtek
[  470.252804] usb 4-1.4.2: SerialNumber: 0113000001
[  470.342243] usb 3-1.4.5: new high-speed USB device number 24 using xhci=
_hcd
[  470.462892] usb 3-1.4.5: New USB device found: idVendor=3D0424, idProdu=
ct=3D7260, bcdDevice=3D6.25
[  470.463449] usb 3-1.4.5: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[  470.463454] usb 3-1.4.5: Product: USB2 Controller Hub
[  470.463458] usb 3-1.4.5: Manufacturer: Microchip Tech
[  470.482827] hid-generic 0003:0424:7260.0008: hiddev98,hidraw5: USB HID =
v1.10 Device [Microchip Tech USB2 Controller Hub] on usb-0000:70:00.0-1.4.=
5/input1
[  470.553515] r8152-cfgselector 4-1.4.2: reset SuperSpeed USB device numb=
er 16 using xhci_hcd
[  470.741284] r8152 4-1.4.2:1.0 enp112s0u1u4u2: renamed from eth0
[  470.931232] usb 3-1.4.3.4: new high-speed USB device number 25 using xh=
ci_hcd
[  471.045488] usb 3-1.4.3.4: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[  471.055485] usb 3-1.4.3.4: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[  471.055493] usb 3-1.4.3.4: Product: USB2 Controller Hub
[  471.055496] usb 3-1.4.3.4: Manufacturer: Microchip Tech
[  479.591248] r8169 0000:05:00.0 enp5s0: Link is Down
[  481.978210] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  481.978233] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  492.996204] r8169 0000:05:00.0 enp5s0: Link is Down
[  495.383326] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  495.383349] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  506.254441] r8169 0000:05:00.0 enp5s0: Link is Down
[  508.641325] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  508.641348] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off

--nextPartKf3tJaRQRNylFnfE9oQh0g--



