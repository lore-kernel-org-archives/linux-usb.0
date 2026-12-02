Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200848;
	b=RrLMxteF5dP4zW1QLbZhOMktCPejTh4FuY3JC9fBZtRoA0Nl51fmxOngm0qU9nIj/Of2
	 EssAsZrMaVekCIS6bixCgdpV4HMW/hjqPUw0YWOiAGeUnzpIzIsqqMgDobYMoo45So4x2
	 Iqd3aLzsLUESJoxJu/jeEYp69JpVFMSZy3EWn/Mq+7iJWiLmBBUJM/6SqXbBfQgMxJQPF
	 YStKZUdr2Vwu4dRlG9lBq+NctB9LnuJftP5iQPPLT5SvLxsgO9MY5Uc4ksIADkx/eRySo
	 s5g6GMUjbghUeM5UDyPbC0HHsUPn3kmp6LiCVU4/l5R8RDv7c0xfmThPE3E3XJVRg5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200848;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=bl1eaEaepUmKlyXPL1uVGe3gdGV6KsL87IYrBfuF04M=;
	b=nqicy1aEgzlF+G98kMATY+fy/LpgzqS0jJA8D2GY6Xh1PcBJvqO2Gla9vCbU1l8VHcgp
	 n2DLzexXRPl6lUaee+cw5A8zqwXFLbGGKGjz3efXX3I1q6IiKZlJs4xHzOfmsAaiOft8f
	 fz0lIDwuHjdcApceuhmy9GvUluQ35rMfK+3v6vbhoJDhnoVNF81FsoL1WshyDnL9r68aQ
	 vE6oME7hv+sbatQOe00hyMW8DQF/UZgCPI14acH7LjpEzPhZJC1CRxVLqtvPNmKQIadJN
	 lZEWprbsFWiX/e1z8pJja1BURZxr2TFMnnZHBgG5qWIQqJCpRa3wC4zyuO7AYRl4f/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=TaO5M7Fn;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A0E606A6AA
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 08:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A0E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=TaO5M7Fn
DKIM2-Signature:  i=1; m=1; t=1796200844;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:nMITK7XdZJu7yRhXDuUVMhvpfi/5
   4yzV+rbkrNS5DBbinH3G9Glm4WE0xDpW4m8naPR9O3HcpBBePkp2ORXdtg7EI7bFjxhT8rhlfXD
   HiRKcK7wf9kW+AhwnU7ieITOoR3zB0yfObrOdYuDqWIOCMP8MleWLFEzafUZa0SOKmhBaZHjj/X
   Da2MDzOCVXzbiqu9H7kYlHkDyPrv1lVQPnvLhSzfK1m9XqYAGa6BZ1kBCauPpMds/pkoniQPIQx
   3HHDQxoi2hOkRQppWS+ORSWgZeL5q8BXyphfP8iclX0/qFSM7wxNcsobEFanAZmsSs6wSudiaSO
   ehwHl+4y2Ml5sA==;
Message-Instance:  m=1;
 h=sha256:
   lgYn08xOgBlxqATLPfL+R9q4RZKt2uw+pL3rKl861XE=:
   bl1eaEaepUmKlyXPL1uVGe3gdGV6KsL87IYrBfuF04M=,
  sha512:
   qEIKJp55CXvoY4CNpxqcsyuFLiN0HOYeLOxbNtcw39hKjdxL4VTqzutm3V8fA7+q586xrHrrtVo/4u1bltOpLQ==:
   bXrmkBCu7Waq8sr2kOdkKWvMgUgYhMjwNrYyAWzgzyko7BxJRlKzui3/5SGO4KkNazAgt4JJizyE95qIjJODIA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796200844; x=1796805644; i=aloebbert@gmx.de;
	bh=bl1eaEaepUmKlyXPL1uVGe3gdGV6KsL87IYrBfuF04M=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=TaO5M7FnwPrkfxv/inblRp0VTM3En6UcjE7VrvzUEMgke3AJBgHNcRbUA50+nrvE
	 g+YQEnSvMzle1suYB0R8fsKMJjTgSM2BGPcYcX7AYyiys6T4BxusLXsuy1h8Nb16c
	 FoFA6MThOjd/8Y75tkxUn2AftwSpPo4REpRoXc+bdSmPyTC1p+iwU+TmAwcgVaGJi
	 /4khhEmSQyiCas5T2qpRqcY2qfunzOwvTQbHuBTsRn673CJtgcOwjTxJhKt/uLlZX
	 IPGG9suTKqqqKiE6bWIcT9qXzl6Tw0mLpvZXcrPqmRoHPDMcof9BJZ6ino7sI1kRO
	 NBc7YCzMgDj6iCarnQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M26r3-1xWBqn3Jqz-00BksJ; Wed, 02
 Dec 2026 09:40:44 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>
Cc: linux-usb@vger.kernel.org
Subject:
 Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel after
 resume on Ryzen 8700G (7.4-rc4)
Date: Wed, 02 Dec 2026 09:40:42 +0100
Message-ID: <aKbuJz1YRx2cKPx0izq_OQ@gmx.de>
In-Reply-To: <4e9adf36-e10a-44d2-8dc4-562120784824@kernel.org>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <f0s1LFlpRC-3qBMJpJGffw@gmx.de>
 <4e9adf36-e10a-44d2-8dc4-562120784824@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-Provags-ID: V03:K1:RXNqU72BxZVudfDaUV27SBmCC+n454Oe8HGP+ECYfxFwQD2wq7w
 hpZ8iFm6IE2JZBbCLvMScQWqpNddUdLxmPvNP3v+HP7dsDCbRh4jwa8sy3aJE1rxhsx0w84
 lr+OUxpiz4+Jo7HbNyBna0EE7tTErX5e1pmmG8Qq/dBaCH0D8vRg3zwzW3a+JhgxhatsE2l
 tfUB/TJDVnyx1jP1rpPDg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:kpuD8yqJsyE=;pVcGQUl+7jkGljtUW2LRv3shSok
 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

On Tuesday, 1. December 2026 20:59:30 CET Mario Limonciello wrote:
> If it's working 100% of the time with just Mika's patch that sounds like
> the preferred approach to me.

Agreed.

> Any remaining black screen issues sound like they would be caused by
> userland then, no?

After the console test I think so as well.

Many thanks to Mika and you for your time, effort and expertise!

Kind regards,
Achim


