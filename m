Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542102;
	b=QWAqTxfZ+hmCJbJRGSbHQi4dqrJAGFdRpgZsoCTib8Uu/1Gy2q3hjrcsgx6cPCem2BbC
	 aOsZozA/SAEHJ0/tcsgZCpNv15K/omU1ZUJ1xPyeReOuqo92dFuPoxmm4jj+rOtPSqKHS
	 /Hx3YNHphs7bg2Q6rv6i+Is3S02e8xnnl6HJJz2THYrf90C+BrNsJyxrBjQCz/H5PXWAQ
	 w4yk/SJ8crdzvQU14dncUVfGSR1Ijf3OOAlgIGTlTv/XsaJDhv1on/kgeZgxp37PLvtKp
	 A6qfVywTan3gIjAYXALAcol+vsWh7695OvQT2Tk0SkxqSjsokGJw39f71m4RWnRegDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542102;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=j7OdYB9DxjzWFZ49PRM5eRiOkIilhSpvpWkxNKLkEjo=;
	b=klntTWpRHdeHsdFYk+dfxzSZ9BsRJ1jReaRAgOBG1Am4SLo3oINUefLmsYkTTdOCuzcK
	 EyGrDE9YIvsIeMdBhsHX8rBaQFom837yT2hfCqJvOO0KWyfEu7m6FxQNg9J6osL/HWMxy
	 Loxvl3qGpfAjOpt235OP54PFgOfSOlVt8VAzvnyzY3aPW7Rxtmc1m6AwDp4wLKmAloRZ5
	 a249QuqXJq1/o15psFr/Gs+hhqEay4xJe+T7Y6Gm4tob05frVuye409kn6mGjYe8/VOAH
	 IN40Hk9TXRVVb3vhbL3YHu/YPoaFAUFsryDhKb8ht6lWxpvpTvr2d7aqeqXx63fFqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=JwZvB+1Z;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BC7606A31F;
	Tue, 29 Dec 2026 11:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=JwZvB+1Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798542095;
	bh=j7OdYB9DxjzWFZ49PRM5eRiOkIilhSpvpWkxNKLkEjo=;
	h=From:To:Cc:Subject:Date;
	b=JwZvB+1ZNCYWbk+1XHipo6iQNKKZO8In7qMereQKP0kPa5Ap3Ux3Mirw2Jv30/NcT
	 1iSsuvEl6Lj7r4cowzuLtNdrHjyAn8BK114R9AtbLReidtqBymtivivAqw39rK3V+Z
	 DNCdialf3P1KhYDNg2L4MCFTcJqdioych5/H6b9A=
Received: from [127.0.1.1] ([240e:604:761::646:697f])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 61390F8; Tue, 29 Dec 2026 19:01:33 +0800
X-QQ-mid: xmsmtpt1798542093tovjphs4c
Message-ID: <tencent_6B529C115DF522AB259395701FB0DD9AAB06@qq.com>
X-QQ-XMAILINFO: Mh8zSn5h7V45cqlpHqlyobADfc98UBaivv04ECNVJTdf9HmWre/D00f3yk9Cd0
	 ugc6w5ii7yJwU96yPLMtyVIrV7r521xv2KoozKIBSSaiCSz4zZsk/EpbewE7x4ac4FdNDQg6Jybp
	 TTgOoGq3EVh3+oA/FVuEdoY4Sc24/2Xj8dPVXnnRHkKpTRU8S+UYxiwIiF+G+ikA+aI+pW01dVXc
	 YoQV/5TVTezwJn9EnR+h6BCsrK7OLc03VyoTLZfsckPX/j2FBGIMD5eERKgkJcAxpyJjHfBQjx0x
	 ZU30iyP/EdXsBVoMN1q8He2iSSPPbMxDQgG5Nc/AJ+dXG8GQ73Fx4gwy//dPleQP/2Azs2syfgGu
	 aJI80X3tFu4FIKWwJ5ozWM31h9G98KgQs7UTcu6Z5CKgnSMOnrsCB7y1sRvZxcbbax8jCJBVwklU
	 Tu2VWJLObGCbvNecmBJy/w4EjfTKXhy6kVt/Jl79yvBPP22z78DUlpJbSnF1JTYGOGKrdhJmuq7J
	 IXyMUJW6zsN23WvV/ZK/yNMvxSX7s7jpAwRtH2c2m8LZ1F/7BgW8WE4cCKmSOBP09O43lKdj9gQk
	 ufcbF+/RpBZd0yqeUTxIedQdntnagm1Te/hqbwifpjZahheX1AKVZq/DLrM/05gEtupDcw/0J59p
	 ddGKJUXKiUWZcb2/ckM0XK4lPOQkJlubQPdz/Y+BB/xT0a1pMycAY2PFjJyQcbXebdzk5oJgZcpM
	 eNNP3V6eJUeaxwY8RV4CIkl5/ykSQANI9+64mJ61/wIGMlZmrNAv4kMXQRjarG3dRTDDNOX4pJTU
	 z18rv5O8EHX4O7+IYJGJsvHKyVuE1UlLPuAe1uZqjVOKwGmbM+110Id3+XsBQa+xseSHCx9tRvnF
	 DpB/XKPRsBf4kiT7lepabsOB/G/TElYpa+7z2ooH1u9EtPVxbIE0xo6qjHPKjIUrRSM1lDl9wVKG
	 4/KZL9OdtRRi6KNDHpZ058kN1q6+jsVyg32CwnZhuNpLTXbcMF4ksWoySP+1JMQ7qYIKysp9F/fQ
	 ZgAYnYaNFiKSNC6yaV0ySKJkvR/5cYdyAHLOixqwjKkoABrk6NjkS3G2iIHEgTEQ2RbW7P1A==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Wencong Xu <xuwencong2003@foxmail.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: Haoli Zhang <26031212468@stu.xidian.edu.cn>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: configfs: protect cdev.configs with gi->lock
Date: Tue, 29 Dec 2026 19:01:31 +0800
X-OQ-MSGID: <179854209126.3396141.5659562537130905438@foxmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Keisuke,

Thanks for pointing this out!

I checked Haoli's v4 1/2 [1] and confirmed it completely covers the
config_desc_make() / config_desc_drop() / gadget_config_attr_release()
race I hit in configfs_composite_bind(), and also handles dynamic UDC
reprobe via bind_lock.

I'll drop this standalone patch in favor of Haoli's series.

[1] https://lore.kernel.org/r/20261216135805.479819-2-26031212468@stu.xidian.=
edu.cn

Thanks,
Wencong Xu

