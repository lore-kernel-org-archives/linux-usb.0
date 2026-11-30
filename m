Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066197;
	b=mtGLgMTghAKIZsN2XT2G/lOzNKPz5EYR/kyF8R7SBNkDyQfVI8HtkTTETuXySkU4vod5
	 hRemDUw5dUnKr5BZJsW92LqzYWOuv9Pn7Gproxh4mV3k1ksSAj6+ZXrigCcoYihuMQr2e
	 +xb+dU2deXtkJ8scD/2/zu/Z27DcGUbs63kmTlcYplXaiT7guhe1tGxIDXZAn9eit9cRK
	 7QBn1kjzxi0OZ+BVuQV6nJZm+K9YS9sFEotFB4IFw4aIiquRWSDF37pKKdfvIIZfZF4kH
	 qeQS5GPvVu8XN3gczwI+/6DX5peO99+oMPVWh0ZTR95PFXP63i/LLUOG7leh6n9GaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066197;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=YRkxe6NEgB1pUFiTn91FXWT7MRNZNdAz6zfqQlMFzGc=;
	b=1N9E1lctG2ck2FxLR4Uh4wYI9KWBnUi15m7DcDseiHUwKsrzzptBmUl7oTZuj1TfpZUg
	 7g/r8Xtb5aAW7QAegziQhmKpsujQ6BYMFNAS5QwcJshiRdnBJPaPQw+hFVOLouK8DiH/W
	 h2AE73NI8t81xvOve/nTKtDFshuR8xLBuBbWgnpFQ4CJwkZD5Nlz5apVUnl4//OjJ7PUW
	 SBRDY8b/1+URPX/z+NwqjhljCuXo3lqFjpaaPBpcwUXDqYo3iYDva9nsK5uPGI7e/5TH7
	 b9RvgdFCIz+CO5aDkM7tL+VHDeS8veBcWCzMcL2HueCWbPjQ5g1bijm0PNGDpWzQpcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cOx+Lw4+;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53224606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 19:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53224606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cOx+Lw4+
DKIM2-Signature:  i=1; m=1; t=1796066193;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:SMXfLBR+4ijrYYLtZGj1oh5SiuFg
   LqYGmePd5JUSV8cGo2uMyHQS3zduNE46NcMKXvTunYfmudZFWLW9WcNb65+u2v/r2qOv7G0WNMM
   wushLAHesuPcYEEfig2EulZp2PMYL6dgIfuTD47zP2ejAMtwbJ4ocOiJlFPIrlvzmZhuAAORHi1
   TuXQfLIon9taoEdl8xQ1AXom6I4nXrMjb1kln03DTJeNcCTLai9pzM2pOqkPRj+7BJkuudPqTMg
   PCNcRxoWkUUCZ/pZGmg+tJv9FfdiDY2OZ77i4taVwI22k7S17ePSNfe1JZSiDshbJ51QjhJVPYh
   XApDdfhP+QW3pQ==;
Message-Instance:  m=1;
 h=sha256:
   Pw3g4OXfiOxCf6FImwzPdX9JytmzgSV5OH+KbywYV54=:
   GTHvT8wxKjIFtO3VY86dHWTMsN+RstN1YyBlbbKBt80=,
  sha512:
   TWU/Mpz4L9LtQf3j0qxHxbCZJuNZFmwpA5YupxO9bkYmcMAGmglQrRpmqHwtlE4d8WnM+CWQxYGteacURFsq1w==:
   J49Cw0IuWDWVsU0H6ZAUZPYPwFp/qKQAy/JPO2+9PXtTw1l3oIWFIzbxJ712Slu/Zf6hz7MrNbv7HQv0jnt/cw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796066167; x=1796670967; i=aloebbert@gmx.de;
	bh=YRkxe6NEgB1pUFiTn91FXWT7MRNZNdAz6zfqQlMFzGc=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=cOx+Lw4+3TyYsfFgJWTtm2EFeIyBSXyokTnHiP33KvI/V+ZLfHvR/8Ior+QkytKq
	 uIlqAmgQdWyonse6a+oQtR4fLINBzHqtvtc8H7cAPglamX/UwzPgFRm8tUOFi/8fb
	 lP+M1ksfEtiqXyVpFihAtBwakogeVFnQKREDKS9AFGdoz1k4fATJB2giigK3q1Qg6
	 6np6zwxAbTByMnkaFdp0caOqZ6h/gOUo/EGX+vv1BQ8CRzLDmNCGHnzG8+EbakQHs
	 BWKnzUWmdNc20K9gJijX5bS0XumVJBmgoAQC2JjNrx354i4mSVkG4HHo+Nx2mZqqr
	 Irtr8S2GgKsredEqqg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M1Hdq-1xWRtk2D3i-00BU0e; Mon, 30
 Nov 2026 20:16:06 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>
Cc: linux-usb@vger.kernel.org
Subject:
 Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel after
 resume on Ryzen 8700G (7.4-rc4)
Date: Mon, 30 Nov 2026 20:16:05 +0100
Message-ID: <M_M6ExAFSL2bkAE8yye4Lg@gmx.de>
In-Reply-To: <af5f9b79-5386-4d0f-af10-d903f91c3c95@kernel.org>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <k7uRJRaAQqmUmtg0ECqwWg@gmx.de>
 <af5f9b79-5386-4d0f-af10-d903f91c3c95@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPartg8uDxSPORvepy6Ynj_WhJg"
Content-Transfer-Encoding: 7Bit
X-Provags-ID: V03:K1:HkdroYecPrZVbMgV1pAT3w4zblSpMtVzBgnb2/E8zr1rKR8wf49
 QlJysrBWECnVH80Bu/p2cPSkJ9MFNxEbG1PYN3C11IjJlNTWZbNn6CzlHff8kFexIEE+b7r
 Z41wwm5zg3nE68iV0L7C4Kq5CwgatH60BXr9uIv2sBgnd8T1rEdlO9QtP/ZECxBd2fePAJC
 +/8Vx+NBuzOVBjSWiVvgw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rDgq6Q6Ucgk=;GHuAb60Q+oNXjpYamiuFMjpdnKq
 SvzsYpYmQ/mYUAFHQCyM3OqqsfQWb1P1DsctRnEa07yrYjDVXoguBLY2Edd0+Vl/9hcIwtohB
 dyZ+wda0hf0gtpvFS/+RB3BpydAdzFRVjeqRkI3Gk+trWniSiM63v9fNDQaEfLzb29LCNfsS8
 a+IWGl4bt9bdWa2oqKhpiHh68ywAXYIZSbAD1olK5uYhDtG6DAYvGjkuvJO6DHSYuk1VbxUlt
 Xp2PYr04c8vtk70tBScaOLlcbZ44EEwwz7jHKdEqjWLOZY0nKXEgghiCoDBKsjnu/sfwRNwce
 5ty5dGxQnCQOTDiFJUt7JHscVHBfcyjBH8bb02QGdBry9X70u6vnw7+NvW6jT/+wQXulsIqlm
 NPVrXyNe4irzcBO9QD4RYNYJBrwQTtPL3ZfUp0pDTmnLYI0EiQ/sEMn3BZPplQb7TXTbXFx/g
 rLRFoB8gJHUAWWLwyyCq0dprs9stjIUZ4qut3xYbhw5CjJPjvJDon2kO57q1jLtrm8X8XSFYC
 dUNC1terwCjursMVWkrVHpXIwuZZVbVAGsCkJLQoRj4c06pE9YFC35b4ArIOYlizHv2QsI+by
 pCt9G+nm6jfuKSHJP8M5CY+2JSHLcPcaiO58HVQrpaUZ3FVIiQorXCs/bXuIO3inoVqLI8F9N
 vRI/8lEpLRSwZJH7+EkHgVeuVpuAfm7zqYnmOmx0tBVGBgdVxDtmJH3U1mCkJumiZUyE3Tixl
 ANvQXvNN//pHoU2TZOjmQ1BmTs6YAs4C12SjsMZJzEjZEck+zXgES/D18NBXZA4m1Wf8TxvZd
 1qMFJKzeSR8yA7xB+km7ETqfYo7N5sJm+ZTK0uJJbWYQEQDCfFxN7Nnea97LFWRNYEOazyX1r
 xOPXMsgV2m7O3lQtB/w5HrViQtzf98/smtrbCycij9NSFIIa59KpaE7kf5DU1tHRimWeoCjDN
 YJ7OzIw2470z6gmlDwBnjtdjeey+32VUrHdcjVU8S+LXx6g8m2tYuudkJyy+tIcA77t2S1ber
 kZrclD2GT+3+pBan2dGeab8FrTVcCbfroXuXXq5mrX3wvT2JgkjBX17Tb9dZTdh41wfQaRmiX
 3iJWSxPZnN1g5wenFLgQO5LPZzDKNJlV+7teTSLlnQP/s9Cmlf9t68RiPj4pn9Ekx6ca3qqN/
 ZfPoxsgSZRHfBou14z6YtcBTkqKopkC2uxRZeLZnzxFvtJF/obL6MVF77IiacFBw6ZcFBKqXY
 cqD3Tyn3z11gas1PEWRoHszwjv/JUX7+6f/xnQFsFpNKQFRSwHfCmAOEiHdPoZJRCqGV8M/6I
 muQgjifnTiIrDyoCICuf6YX/5FBcAQ2NB815pYfA72NKf2cqx8N1I737zPwBLtJROVk6dRHvw
 A69WzFOopqeE5CWH4orCYYXneNPozv14b6wCW327g7YpBjb+u/Nb+Fqm3KtsUnvuSflMCRxKk
 qyQihc66izTBJ52NxVb459XwUY4oAqwlEjmv6jUqxeftBA/afYEgjwcUbD7Vg5WYq+CCa/eRU
 U4ZDCeMWgnMuGvjk02mzsYCaZWVnwPSD0HEcW8HCm3QDHoNG4b1EdXczM4A7kK27GvQ7m0Okm
 qodfJ88Dd8HYq8ExG0G+oWRdOXHUmhbHgLiyhByaJta7G7GYICaunZyqM7qDLY1pIvgkLlggl
 RjrJ8iY1UwQnh72qIjCY8a22eOdX+vwOkSrfwopseKftZswJj3VP4Ip6m6IAO6YDf0i1SUvvY
 Wz9rCMlqtUkfFjg+M9ylRHhl6Hq7zM4EbwhJz8XApwKGw77czib5gukKYDCkxmdc1IaKHYQTv
 nZiKpm52v76rSWQuY5w9BbU+iJdKcn7q/ua0cKTcHqhKvG1oU+mWwAmuyp/dQcG3Vcj5ETnu/
 1biBNcDnRnqEuOq3HmkAJnapPai4To/V5WGygzbgouAN9cQRY9P/OUxhvOPJNcQrvhEjTepTt
 S5WIerjLRuBE8W27etp4mTnHXZhgLpu36YD01Tb6i3Dwk+pWU5vOIFvQOUYk3q/J/5HwZ6/hQ
 80Ne20RB8MuPOxdOda55F6nTAHegzUuGRinaFCbILsX0+/w9uVkzptMW9nnn4xmfRCwTd4Qdx
 Ec0Xr6ieTpJqqrBKUX2MhonYtILnsBJF7X/RqwJs4/4YZ71aWBKnkgTr+nWw7F9fAszngFtEP
 LN6Oq/17mxy0uXxMCO4Qk6TSw7BX9IO9HT+UV/N6W8GKQGLhXiyv8trInAjyIKzhOAPS/JZMc
 m/Mc4S3+Yv5ynAIZrfr9lV/vW6eQYwPAtApxRz5A6LqY4+071F8YtTlWvqIzxgXJiEoTO/bMs
 SH6mxZ1ZezN5pT5opZAq/xVXtsHz4BGN04X6J9bdJXWPLtKknEhDikISlXkxbeFzf26H93R4e
 TsI7ytoURs3PoYbpi5rfVRRJBLH8fKUM+Ohom448Own9g7Q7DwyoOZOC+Sam8HxhdHTHG01BR
 bMQQ8nipaAkSuUcIchUzxc6ZvB+r3dZy0oswB0wjAVOGO4MwdmXsTyYxWT1imDcxAzFIGjU+o
 9b8ypeI5P+FFYy0uUBM9ROkTYSK+zGtcStoo9jo25rdiI/uibps1UPBg8SwS9iT3G+gRHwD4Y
 jURQQ8wIjwFRAesRRs+A54rcjx6ICEgThVSJe4y862Td/tq64eoxPaP6wx1TJnpFOv6LHZ8jv
 whWNvF3zlILZpJZ9iyTBGch+C1t+p0u3LafQEW8h3E9XaoyqgCm/q/QmfKdJqIPlWr81NBnxQ
 GtrBpWBXl1Tfs3LbEMnBWWjFRK0U/lwQ/AlvQn7oL1AIWT+YJmqUWrN0nNkQ7/ylQrxSveW6C
 Awo9USAWbYvnfm5RP4TUKpHi8OICVxxHdXDG5j3EeTwF4bFtLnMWMqDFoTbZlyAGvRvLP+9wU
 rWJcNyt+hdYt/RCrwKAzN9c7o5IMEJGX9aHO802qdSppzao2757N3HTmTn3xyo/dOrfwEuYSi
 TnNWGBC+q9fmsr+5g3Uzavoitx5GXNMngrvllftr8RhlHYdUQK1siezmeaoaTQvlHzXYjVr7Z
 z87/UzGtB9UPF6e1Oge14yt4ynEfLhPZScIK5HnfqYzU8Wo6Jx3R3KOq71iZW+Ghpz8kkkD4m
 kujlXRLPqL0r3CY9QrkChItxD7OlhBmZgUqGixNLB8ZgR4UDZjNp8y3A+0TN2lzu7aBHcZUk/
 xGoORFz3FeGdDox+LuWXt+jMkIRkxjEgyERVTEgkIsmXezGBksIzt6xtNmyXx2vSYTmzxwUlr
 xpGy7TIEPRcLHqD5Bs8QkdWdxajsE9HYmwVXmkX904K+15d4BU8U/8CU3dpyrD56GHvDuo9oA
 wAvD6omiaTVWjH9KtIahUFyfcl6JwiuKJ6vBnyGQqjE8gWxM7YFR5m2iy7nldO8KC5tk/PzY0
 Nr6noBEGuPUYf+D05bouBS3QCIkOLv6d+djQh+hkFBSwhhvlIBeo2/3QPZ/EwCNQ9P6k5btia
 voaLMa7YD8X2igeq+XnVtRUAnNLQYlrYNWeSN/RlWsZwoxxyFr+UkuiSi1zZxZgUVBelVIiFc
 GOboslhqeP0W+mjv0yjqhleTJZdl9cW59DqbS4PsVVAz1PqUAKaSJdeBaGtbofprnM2MtOklz
 ZO2q9k4C2WmpjPMM5xIW0z0X/f+vaBytUoutVP6O5PHvK25L6W03Df0Jnna5rP8y3m6+IqhcK
 Hpm+Y0keIQWYKyoCNEVIf2YXAydh57prvvJRiCsQJwUC9JR5+GqG5ArL1e33Lcr0dS+FD2mlw
 37H/MQJF69jSaqzfgn4enhjk7dSM1eJ4pquvE0yinV8/ot7KoqBRj1Cm9ucvZkirALF3Kkml0
 RAj+pIrVO0knOWbBaH+eCgAcA1nDln1OwwafayFcqSShfHddzYmIctS7H4fscjX4pT6N+yNiI
 /ECVNt3viP4vHUYykoDCG/0Udm4gyksZGVCY7EfaWLeebx9qBDr3vatNpQ56O4glUpvNp817y
 HkMBxlXy4YyeeZb60SRgO8EMrzMIst8cywUHG0+BgUz+eMfEy6wUAnxk9YWrYQ1pcLCMCaKXF
 K7rq6+hhzSJiNGI4aWUb78qv97NQVdvaCuWIm1H/rdoTxd8/Ql723kPEkaFunn9JR287o+6UV
 G5h4yGybnGkI9QYL6bRKWLvGIbOYGzZOLsmHe56rMW/EZapiT4zeDU9x+7KC6CyKRmMQqHGat
 pZGn4ZbP/bHB+A4l9DF52mdiexxBUSSqVQyNy6Gwco9lW67WKBJUPMpklCKOg8AjR3LtSqARu
 +MO/OEOugelFDdKogkrL8VfVrWy3dzfs3TZ/Fq84kvR5AJIDJ+uimRVR3bLHVTWp55/96pAwR
 XqDPQC7pkrrZVgA5xv1Sf8QaebsGcj0DplNMVU1AlHhzlxdIJYi8moU+pIXZihgBhOsFU0jeE
 rpaBZdfiCcH7lL1C9swj8tGiGMb1zqlGX9ZNS1LnUIXyYvxOKRqRdO1k7DLr8HdssrSGMYTFU
 ilX0MczsCrIUh1/+bZ0UBPjHXXKedO9gitXbX66aJS8EjYgEqeFITKFLzA1MmRXZ/hs/oALW8
 srHcXXZHGu1NpyY6dinZFcn3M6nNPdqJH7YEfYYLa4aQB3rOhI+IKIrpyf0pfTPHUL+Fe5G9Z
 LMEOQWQagtrnnO6KGMnXnjQFgEt7I7RpNtXSVXC+g2OcQYW013fCLyMnWJWuYelKgNhi/k7BR
 0fRADU4Q1mnNlisa4TnlBH3J5trqdz8C8GytcJH58C3avbP1nEyCylhZ2DDNy2qwx9oj5Vknn
 KMeCYdI4i7XzcHBYHhCQSuKn+AwAFAyJ/Ah2x3SwRWOeR4xCbxQQuEor2JDR1B9QoRZej2Om/
 NBcWxvuMhYq2PZK11Z14y5EHXLI//dsI0pjsAtrXl1s1on1pb2G2ST/Pbb8zxM12zzmtCajpb
 /x5kDdhBaVgGjGtXeD5JYKbjc26t6JN4qQY0EkHipHWlj3pagyBn0BMIa8rvnPWrAacUfhJlV
 mFrVssOr7WGbkqj2hCS/2wRPNjr5LEmcZ+9Tcg/PSGPyAWim0a1zzUzniNa/PQdq33tENud86
 B+dswtvs2X37bjBo/UZvDfs0vRstfIu5eJ2mxx60NR/po7W61AneICLluL9ld9ffbLxhlisH3
 d4SoZa7UOnXYCY9V+C8BWf9gkOjZRQQmtvhYn3xb+hE2XdOWGZW/DNXtYWCvxde15JDZHo0o+
 ywFE0RP00U5mgHvo1kjEBopemUoTOD/qve3TBE0UZPdJruZF8LzzAeIXxdvp2ZScUnVVcrZpx
 Sjtlo9wN9nVVTVkZVCqgcxQNwI7tfViFY2TBqHztIPtlhqH7N8Cuyg9jK0Q80GN0ew31ozrK8
 FudNeZbmwucGrfwfLkYoRFIVU66n+hcPg1suictuW0epeAjR3+3UHz8i5sMlOUgh/PpYGrTTS
 saBsliKJC/xpL9fhcu1wQi3FXxChjAzMyLI2Lr0yIB/eMHueJMiiaNUw0UHoToLy3p9xWwm5h
 CqJMrdBNw+kDus27rmrnd8yWpTaJN7vk0bAWkOnPZz/Qv46TIJvOCDE5H3PRKvdDJ0D0jx2cK
 KB0EZTq9b+MLBZNuRm6jmBmi5o8nuZ+s6kP5xLBrwgiOQKzUps9+3j7OsR6sITgRghLGKZDba
 z5L7ytIDaOp0JcjVnCcVODCg5ywBrXx0lhmgVCy8x9ApHG3uZDqhIaNHGY2cQFzYi6okT1Zcl
 GO54GF7fIfuMOWsbUjoI6x3Wl1ydrjAboUJWpD/+oBfMt6lTdJ/1M8RzvMB4ClRHSNZdTxtfI
 o21assOkW6LGEjabCXLs8NY6NWTzVLJdrXtyu7gGZInyA1neSD/qLP1tKfHVYO1lCdSZsr22I
 OkZ7Q+GJYXfHHAAlMwjivnKy9e9a92GngZ1zDVpk8jAPoxL0890xdJOQm05OMLJG0vUTyHeLx
 MVEoYxGqpNa3UakWMZH1tXMHeFqMyaw6jiZoEYTHgr8t6ZYlidhQ8ABbsTTxHgJ8KOE02bQXl
 9G6YuM3yyjngGbA9BGLORQR4JjxqKJkl1mCbOUR1PjyBeaLefWG6nkz9JVYckR2DehE+PiS75
 TvH3EEFc68lXotJBGynmILRX7ilzi2MezRcdqL6TQOF67XS2n3qrh4PwMStWIWnG/s/0nVLTj
 pSUvL464FJVEyTakQ0t4IQjmHfoDQbLVTgBnSloNhTymfNRiI7NSg2AHNaa03I8subI6+29Gp
 ZzruKw2cE6wjd51R/F9+UEAEzqoi6qcrRnOaI1xanU9xCy5L4xg7na/3h7ld96l/WPXahUyC6
 f6meWUpqwr9VgM0yNxkXZUXGnoKTGNGUVSY/tWZ+xYHfrBw7AF3dYvTJ7S97KhCifSJVPVDSV
 yJechkvIVrIv1DtomFm3imuZw+gnj5u/94SlobhlmHLZtr2Pv6IMryhat7ngbmKa0UcsgsfTL
 VgPOiDI/1dlNjdjQUBGRYtvz8KM2rSS543erPGsNlWFis2yTFl4j146sRbX7kR4HIEGh9r3Qg
 4qDfXd+QPSFSvqhvxebJWYS7MfnzFh5M420CI+gasr++LeyqH6BgPjjlEj9Uwwz/MfkfE8PvV
 i02KBCCUc7S2OqxBWzGl3zvV7GVMrqRn3XCsFXRO9ArfcNbFKcVb9pB1RAwEK7JOJv03KnoDp
 5RqjpwA0m8WBo4bKbgKL/9KwS6PED93K0ZlgPjVETNdP0AE0o0bbsyfsPeqJDlFDLZ2tVJBgX
 GEC9ojUSeJEk1DJwe16wHxW9JCVmuEE8z5/KO5QuONFTwPOZ9+l5B23penHA4NCnzdbc2Tgb3
 8sU38ebs1LCCkNEoo1lSjDBzdaIESe/Mj9fn4ykmMMAKC52beJ8ceI4c3Rrh8QQIQtd6+JYoe
 oBl0z0WeRdmftxBKrFN3uSROvTDl7HdPWxsSjNvJU7QQiiW229HFfxT9ZVErioKJ4mwruUuMt
 dIAsqPNDJoTNfSvt5Td+NJ/a9nHrPl/+3OA7ne8pI04ui32XbJ5ri8AUYuqh+VhqJZyfxwXeC
 J4RIy/hSRyXrVRpOzq5o3N+b0HZYTsCXvhCt9yWnmvx6R//dOv+OW0y5Wr0mzGu9q9zhUScUp
 W+P3614j4InKejuLh3h1vtDQ3lOaKzUJU/b6pXSxJ2921GfKNB+juPTU59gxYR+INg93FWllc
 gnNuDVDhydh/R5sCCNN4HiOGGe7whxK7t/cZ9jM/44tM1F89Au1LVwq05LATvQj9pGO1MD02M
 lDsYFNHmMPWcIGinCJQvP5+icdz0s0EOl9lceWFh7BZd8vMzWR4It1M3pixJABPPKLvZJEHlF
 WKecVSA6+Yc9cvcFosDRBn33OnW9JAINnJ2hV8+ezwmkYwxU8HYLu5ASaX3jaB/iz1dTk0PFf
 sqyDh+9IgbJtE5RTDAsqvy4ApL8gTBFseQLqw==

This is a multi-part message in MIME format.

--nextPartg8uDxSPORvepy6Ynj_WhJg
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi Mario,

On Sunday, 29. November 2026 04:36:45 CET Mario Limonciello wrote:
>=20
> A few ideas.
>=20
> 1) Can you force a modeset after resume?  You can do this with a CLI
> tool like modetest if you don't have a drm master running.  Or you can
> do it from your compositor (like kwin or mutter).

No, because after resume kscreen-doctor complains that there are no output=
=20
screens. Sorry for not providing exact output but it aborts momentarily af=
ter=20
resume when remotely accessing the machine by ssh.

Before suspend it produced this:
Output: 1 DP-2 68382564-284f-4c12-80de-9c08948d1c05
    enabled
    connected
    priority 1
    DisplayPort
    replication source:0
    Modes:  1:3840x2160@60.00!  2:3840x2160@120.00*  3:3840x2160@119.88 =
=20
4:3840x2160@120.00  5:3840x2160@60.00  6:3840x2160@59.94  7:3840x2160@50.0=
0 =20
8:3840x2160@30.00  9:3840x2160@29.97  10:3840x2160@25.00  11:3840x2160@24.=
00 =20
12:3840x2160@23.98  13:2560x1440@120.00  14:2560x1440@59.95 =20
15:1920x1200@59.88  16:1920x1080@120.00  17:1920x1080@119.88 =20
18:1920x1080@60.00  19:1920x1080@60.00  20:1920x1080@59.94  21:1920x1080@5=
0.00 =20
22:1920x1080@30.00  23:1920x1080@29.97  24:1920x1080@25.00  25:1920x1080@2=
4.00 =20
26:1920x1080@23.98  27:1600x1200@60.00  28:1680x1050@59.95  29:1600x900@60=
.00 =20
30:1280x1024@75.03  31:1280x1024@60.02  32:1280x800@59.81  33:1152x864@75.=
00 =20
34:1280x720@60.00  35:1280x720@59.94  36:1280x720@50.00  37:1024x768@75.03=
 =20
38:1024x768@60.00  39:800x600@75.00  40:800x600@60.32  41:720x576@50.00 =
=20
42:720x480@60.00  43:720x480@59.94  44:640x480@75.00  45:640x480@60.00 =20
46:640x480@59.94  47:640x480@59.94=20
    Custom modes: None
    Geometry: 0,0 2649x1490
    Scale: 1.45
    Rotation: 1
    Overscan: 0
    Vrr: Never
    RgbRange: Automatic
    HDR: incapable
    Wide Color Gamut: incapable
    ICC profile: none
    Color profile source: sRGB
    Color power preference: prefer efficiency and performance
    Brightness control: supported, set to 40% and dimming to 100%
    Color resolution: automatic (10), range: [8; 16] bits per color
    Allow EDR: unsupported
    Sharpness control: unsupported
    Automatic brightness: unsupported
    Auto Rotate Policy: incapable
    Adaptive backlight modulation: unsupported

> If a modeset makes it work I'd guess we're missing an HPD event to
> trigger all the GPU driver actions.  Maybe at the end of
> tb_add_dp_resources()?  Or right after where it was placed in
> tb_restore_children()?  Not sure.

Related to this, output of
$ for i in /sys/class/drm/card0-DP-*/status; do echo "$i: $(cat $i)"; done

Before suspend:
/sys/class/drm/card0-DP-1/status: disconnected
/sys/class/drm/card0-DP-2/status: connected
/sys/class/drm/card0-DP-3/status: disconnected
/sys/class/drm/card0-DP-4/status: disconnected
/sys/class/drm/card0-DP-5/status: disconnected
/sys/class/drm/card0-DP-6/status: disconnected

After resume:
/sys/class/drm/card0-DP-1/status: disconnected
/sys/class/drm/card0-DP-2/status: disconnected
/sys/class/drm/card0-DP-3/status: disconnected
/sys/class/drm/card0-DP-4/status: disconnected
/sys/class/drm/card0-DP-5/status: disconnected
/sys/class/drm/card0-DP-6/status: disconnected

> 2) I guess I would say try drm.debug=3D0x106 and then let's see what
> events show up during the resume cycle to confirm this too.

Please find dmesg with with 'drm.debug=3D0x106 thunderbolt.dyndbg=3D+p' at=
tached.=20
Seems like verbosity made dmesg ringbufer overflow, but the suspend/resume=
=20
cycle is still contained.

One more observation, the following suspend/resume script seems to fix it:=
=20
means a single keypress wakes the system up and the unlock screen is displ=
ayed=20
after about 20-50 seconds randomly, but very reliably:

#!/bin/sh
# File: /etc/elogind/system-sleep/99-bolt-wake.sh

# USB controller: ASMedia Technology Inc. ASM4242 USB 4 / Thunderbolt 3 Ho=
st=20
Router (rev 01)
PCI_ADDR=3D"0000:71:00.0"

case "$1" in
  pre)  # suspend
    if [ -e "/sys/bus/pci/drivers/thunderbolt/$PCI_ADDR" ]; then
      echo "$PCI_ADDR" > /sys/bus/pci/drivers/thunderbolt/unbind
    fi
    ;;
  post)  #resume=20
    if [ ! -e "/sys/bus/pci/drivers/thunderbolt/$PCI_ADDR" ]; then
      echo "$PCI_ADDR" > /sys/bus/pci/drivers/thunderbolt/bind
    fi
    # Wait up to 5s for the USB4 DP tunnel + amdgpu hotplug to report=20
"connected"
    for (( i=3D0; $i < 50; i++ )); do
      if grep -q "^connected$" /sys/class/drm/card0-DP-*/status 2>/dev/nul=
l;=20
then
        break
      fi
      sleep 0.1
    done
    ;;
esac

BR, Achim

--nextPartg8uDxSPORvepy6Ynj_WhJg
Content-Disposition: attachment; filename="tb-resume-bug-dmesg.6.txt"
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="UTF-8"; name="tb-resume-bug-dmesg.6.txt"

[   36.974766] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[12] 125
[   36.974769] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[13] 126
[   36.974772] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[0].range_min_qp 0
[   36.974776] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[0].range_max_qp 2
[   36.974779] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[0].range_bpg_offset 10
[   36.974783] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[1].range_min_qp 2
[   36.974786] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[1].range_max_qp 4
[   36.974789] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[1].range_bpg_offset 8
[   36.974793] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[2].range_min_qp 3
[   36.974796] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[2].range_max_qp 5
[   36.974800] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[2].range_bpg_offset 6
[   36.974803] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[3].range_min_qp 4
[   36.974806] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[3].range_max_qp 6
[   36.974810] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[3].range_bpg_offset 4
[   36.974813] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[4].range_min_qp 4
[   36.974817] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[4].range_max_qp 6
[   36.974820] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[4].range_bpg_offset 2
[   36.974823] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[5].range_min_qp 5
[   36.974827] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[5].range_max_qp 7
[   36.974830] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[5].range_bpg_offset 0
[   36.974833] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[6].range_min_qp 5
[   36.974837] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[6].range_max_qp 7
[   36.974840] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[6].range_bpg_offset 62
[   36.974844] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[7].range_min_qp 6
[   36.974847] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[7].range_max_qp 8
[   36.974850] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[7].range_bpg_offset 60
[   36.974854] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[8].range_min_qp 6
[   36.974857] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[8].range_max_qp 9
[   36.974860] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[8].range_bpg_offset 58
[   36.974864] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[9].range_min_qp 6
[   36.974867] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[9].range_max_qp 9
[   36.974871] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[9].range_bpg_offset 56
[   36.974874] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[10].range_min_qp 7
[   36.974877] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[10].range_max_qp 9
[   36.974881] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[10].range_bpg_offset 54
[   36.974884] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[11].range_min_qp 8
[   36.974888] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[11].range_max_qp 10
[   36.974891] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[11].range_bpg_offset 54
[   36.974895] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[12].range_min_qp 8
[   36.974898] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[12].range_max_qp 10
[   36.974902] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[12].range_bpg_offset 52
[   36.974905] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[13].range_min_qp 10
[   36.974908] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[13].range_max_qp 11
[   36.974912] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[13].range_bpg_offset 52
[   36.974915] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[14].range_min_qp 11
[   36.974919] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[14].range_max_qp 12
[   36.974922] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[14].range_bpg_offset 52
[   36.974942] amdgpu 0000:72:00.0: [drm:dsc2_enable] enable DSC 0 at opp pipe 0
[   36.974951] amdgpu 0000:72:00.0: [drm:update_dsc_on_stream] Setting optc DSC config for tg instance 0:
[   36.974980] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2160, 4400x2250@1188000Khz}
[   36.976546] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_streams Finished.
[   36.976554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 0 ----------
[   36.976559] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 0 connect_status: 2 dpms: 3
[   36.976563] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976567] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 1 ----------
[   36.976570] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 1 connect_status: 2 dpms: 3
[   36.976574] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976577] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 2 ----------
[   36.976580] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 2 connect_status: 2 dpms: 3
[   36.976584] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976587] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 3 ----------
[   36.976591] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   36.976594] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976597] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] pipe_ctx dispname=DELL U3225QE
[   36.976601] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   36.976604] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW crtc en: 1 a: 1 m: 1 a-chg: 0 c-chg: 1
[   36.976608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 4 ----------
[   36.976612] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 4 connect_status: 2 dpms: 3
[   36.976615] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976619] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 5 ----------
[   36.976622] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 5 connect_status: 2 dpms: 3
[   36.976625] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976629] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 6 ----------
[   36.976632] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 6 connect_status: 2 dpms: 3
[   36.976635] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976639] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 7 ----------
[   36.976642] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 7 connect_status: 2 dpms: 3
[   36.976645] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.976676] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_on_stream] VRR packet update: crtc=411 enabled=0 state=2
[   36.976717] [drm:event_property_validate] [HDCP_DM] disp 3, connector->CP 0, (query, work): (0, 0)
[   36.979657] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update]     pipe topology update
[   36.979663] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update]   ________________________
[   36.979667] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  slice0  stream0|
[   36.979672] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0----OTG0----|
[   36.979677] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx]  |________________________|
[   36.980208] amdgpu 0000:72:00.0: [drm:dsc2_set_config] programming DSC Picture Parameter Set (PPS):
[   36.980212] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	dsc_version_major 1
[   36.980215] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	dsc_version_minor 2
[   36.980219] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	bits_per_component 10
[   36.980222] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	line_buf_depth 13
[   36.980225] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	block_pred_enable 1
[   36.980229] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	convert_rgb 1
[   36.980232] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	simple_422 0
[   36.980235] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	vbr_enable 0
[   36.980238] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	bits_per_pixel 256 (16.0000)
[   36.980242] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	pic_height 2160
[   36.980245] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	pic_width 3840
[   36.980249] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	slice_height 108
[   36.980252] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	slice_width 960
[   36.980255] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	slice_chunk_size 1920
[   36.980259] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	initial_xmit_delay 256
[   36.980262] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	initial_dec_delay 684
[   36.980265] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	initial_scale_value 10
[   36.980269] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	scale_increment_interval 1901
[   36.980272] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	scale_decrement_interval 160
[   36.980275] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	first_line_bpg_offset 15
[   36.980279] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	nfl_bpg_offset 288
[   36.980282] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	slice_bpg_offset 379
[   36.980285] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	initial_offset 2048
[   36.980288] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	final_offset 4336
[   36.980292] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	flatness_min_qp 7
[   36.980295] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	flatness_max_qp 16
[   36.980298] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	native_420 0
[   36.980302] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	native_422 0
[   36.980305] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	second_line_bpg_offset 0
[   36.980308] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	nsl_bpg_offset 0
[   36.980312] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	second_line_offset_adj 0
[   36.980315] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_model_size 8192
[   36.980318] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_edge_factor 6
[   36.980321] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_quant_incr_limit0 15
[   36.980325] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_quant_incr_limit1 15
[   36.980328] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_tgt_offset_high 3
[   36.980331] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_tgt_offset_low 3
[   36.980334] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[0] 14
[   36.980338] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[1] 28
[   36.980341] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[2] 42
[   36.980345] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[3] 56
[   36.980348] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[4] 70
[   36.980351] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[5] 84
[   36.980355] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[6] 98
[   36.980358] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[7] 105
[   36.980361] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[8] 112
[   36.980365] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[9] 119
[   36.980368] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[10] 121
[   36.980372] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[11] 123
[   36.980375] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[12] 125
[   36.980378] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_buf_thresh[13] 126
[   36.980382] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[0].range_min_qp 0
[   36.980385] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[0].range_max_qp 2
[   36.980389] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[0].range_bpg_offset 10
[   36.980392] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[1].range_min_qp 2
[   36.980395] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[1].range_max_qp 4
[   36.980399] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[1].range_bpg_offset 8
[   36.980402] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[2].range_min_qp 3
[   36.980405] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[2].range_max_qp 5
[   36.980409] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[2].range_bpg_offset 6
[   36.980412] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[3].range_min_qp 4
[   36.980416] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[3].range_max_qp 6
[   36.980419] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[3].range_bpg_offset 4
[   36.980422] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[4].range_min_qp 4
[   36.980426] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[4].range_max_qp 6
[   36.980429] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[4].range_bpg_offset 2
[   36.980432] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[5].range_min_qp 5
[   36.980436] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[5].range_max_qp 7
[   36.980439] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[5].range_bpg_offset 0
[   36.980442] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[6].range_min_qp 5
[   36.980446] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[6].range_max_qp 7
[   36.980449] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[6].range_bpg_offset 62
[   36.980453] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[7].range_min_qp 6
[   36.980456] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[7].range_max_qp 8
[   36.980459] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[7].range_bpg_offset 60
[   36.980463] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[8].range_min_qp 6
[   36.980466] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[8].range_max_qp 9
[   36.980470] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[8].range_bpg_offset 58
[   36.980475] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[9].range_min_qp 6
[   36.980482] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[9].range_max_qp 9
[   36.980487] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[9].range_bpg_offset 56
[   36.980491] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[10].range_min_qp 7
[   36.980495] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[10].range_max_qp 9
[   36.980499] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[10].range_bpg_offset 54
[   36.980503] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[11].range_min_qp 8
[   36.980506] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[11].range_max_qp 10
[   36.980510] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[11].range_bpg_offset 54
[   36.980514] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[12].range_min_qp 8
[   36.980518] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[12].range_max_qp 10
[   36.980522] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[12].range_bpg_offset 52
[   36.980525] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[13].range_min_qp 10
[   36.980529] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[13].range_max_qp 11
[   36.980533] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[13].range_bpg_offset 52
[   36.980537] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[14].range_min_qp 11
[   36.980541] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[14].range_max_qp 12
[   36.980544] amdgpu 0000:72:00.0: [drm:dsc_log_pps] 	rc_range_parameters[14].range_bpg_offset 52
[   36.980568] amdgpu 0000:72:00.0: [drm:dsc2_enable] enable DSC 0 at opp pipe 0
[   36.980577] amdgpu 0000:72:00.0: [drm:update_dsc_on_stream] Setting optc DSC config for tg instance 0:
[   36.980600] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated front end for pipe 0
[   36.980615] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 to 3 segments
[   36.987923] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notify ELD: 0
[   36.987931] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld] Get ELD : idx=0 ret=0 en=0
[   36.987938] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notify ELD: 0
[   36.987942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld] Get ELD : idx=0 ret=36 en=1
[   36.988451] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   36.988820] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   36.994016] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   36.994029] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   36.994050] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 3 ----------
[   36.994059] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   36.994065] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   36.994070] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] pipe_ctx dispname=DELL U3225QE
[   36.994074] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old crtc en: 1 a: 1 m: 1 a-chg: 0 c-chg: 1
[   36.994079] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   36.995192] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:504]
[   37.002736] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   37.235683] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:507]
[   37.235772] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   37.237782] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   37.238602] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:507]
[   37.238997] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   37.239125] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:510]
[   37.255828] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:511]
[   39.040851] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   39.040868] [drm:event_property_validate] [HDCP_DM] disp 3, connector->CP 0, (query, work): (0, 0)
[   40.351236] input: M720 Triathlon Keyboard as /devices/virtual/misc/uhid/0005:046D:B015.0007/input/input14
[   40.351408] input: M720 Triathlon Mouse as /devices/virtual/misc/uhid/0005:046D:B015.0007/input/input15
[   40.351722] hid-generic 0005:046D:B015.0007: input,hidraw6: BLUETOOTH HID v0.13 Keyboard [M720 Triathlon] on 44:fa:66:66:18:84
[   40.464539] elogind-daemon[2760]: Watching system buttons on /dev/input/event14 (M720 Triathlon Keyboard)
[   45.155269] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:501]
[   45.220705] elogind-daemon[2760]: New session 2 of user achim.
[   45.256759] elogind-daemon[2760]: PID 4186 for service 'openrc-user' uid 1001 inherited audit session 2 from its parent, ignoring inherited audit ID.
[   45.363628] amdgpu 0000:72:00.0: [drm:drm_internal_framebuffer_create] non-zero modifier for unused plane 1
[   45.363917] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   45.364441] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:504]
[   45.378623] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   45.385397] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   46.057469] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:431:HDMI-A-1]
[   46.057484] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   46.057542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:441:HDMI-A-2]
[   46.057546] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   46.057589] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:448:DP-1]
[   46.057592] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:448:DP-1] disconnected
[   46.057636] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:456:DP-2]
[   46.057785] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:456:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   46.057792] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:456:DP-2] CEA VCDB 0xea
[   46.057796] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:456:DP-2] DisplayID extension version 0x12, primary use 0x03
[   46.057800] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:456:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   46.057804] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:456:DP-2] ELD monitor DELL U3225QE
[   46.057808] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:456:DP-2] ELD size 36, SAD count 1
[   46.057816] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] VRR: enter signal=32 hdmi_vrr=0 mrange[48-120] hdmi.vrr_cap[sup=0 min=0 max=0]
[   46.057822] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] VRR: amd_vsdb fs_sup=0 min=0 max=0 fs_capable=1
[   46.057825] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] VRR: caps result: freesync_capable=1 min_vfreq=48 max_vfreq=120
[   46.057854] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.057874] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058045] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058054] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   46.058058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058143] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058152] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   46.058154] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058239] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058249] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   46.058252] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058324] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058332] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058402] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058410] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058480] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058558] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058566] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058635] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058717] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058725] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058794] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058802] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058876] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058884] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   46.058958] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.058967] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   46.059038] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059047] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   46.059112] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059122] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1200
[   46.059179] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059186] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059245] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059305] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059314] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059367] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059372] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059420] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059426] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059475] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059481] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059531] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059537] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059586] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059592] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059642] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059648] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059697] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059703] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059752] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   46.059817] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059826] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1600  height:1200
[   46.059890] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059900] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1680  height:1050
[   46.059964] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.059974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1600  height:900
[   46.060037] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060047] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   46.060111] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060120] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   46.060184] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060193] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1280  height:800
[   46.060258] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060267] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1152  height:864
[   46.060319] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060325] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1280  height:720
[   46.060371] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060377] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1280  height:720
[   46.060424] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060430] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1280  height:720
[   46.060500] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060510] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1024  height:768
[   46.060590] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:1024  height:768
[   46.060663] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060673] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:800  height:600
[   46.060737] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060746] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:800  height:600
[   46.060800] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060806] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:720  height:576
[   46.060852] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060857] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:720  height:480
[   46.060903] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060909] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:720  height:480
[   46.060967] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.060976] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:640  height:480
[   46.061028] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.061033] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:640  height:480
[   46.061079] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.061084] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:640  height:480
[   46.061130] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.061135] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:640  height:480
[   46.061193] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_for_sink] Trying RGB with 10 bpc (encoding_mask=0x6 bpc_mask=0x540 requested_bpc=10 drm max_bpc)
[   46.061203] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_settings] Destination Rectangle x:0  y:0  width:720  height:400
[   46.061260] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:456:DP-2] probed modes:
[   46.061263] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 2168 2222 0x48 0x9
[   46.061267] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 2168 2178 2250 0x40 0x5
[   46.061271] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 2168 2178 2250 0x40 0x5
[   46.061274] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 2163 2168 2287 0x40 0x9
[   46.061278] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 2178 2250 0x40 0x5
[   46.061281] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 2178 2250 0x40 0x5
[   46.061284] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 2178 2250 0x40 0x5
[   46.061287] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 2178 2250 0x40 0x5
[   46.061291] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 2178 2250 0x40 0x5
[   46.061294] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 2178 2250 0x40 0x5
[   46.061297] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 2178 2250 0x40 0x5
[   46.061300] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 2178 2250 0x40 0x5
[   46.061304] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443 1448 1525 0x40 0x9
[   46.061307] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 1448 1481 0x40 0x9
[   46.061310] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 1209 1245 0x40 0x6
[   46.061313] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084 1089 1125 0x40 0x5
[   46.061317] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084 1089 1125 0x40 0x5
[   46.061320] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 1089 1125 0x40 0xa
[   46.061323] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 1089 1125 0x40 0x5
[   46.061326] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 1089 1125 0x40 0x5
[   46.061330] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 1089 1125 0x40 0x5
[   46.061333] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1089 1125 0x40 0x5
[   46.061336] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1089 1125 0x40 0x5
[   46.061339] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1089 1125 0x40 0x5
[   46.061342] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1089 1125 0x40 0x5
[   46.061346] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1089 1125 0x40 0x5
[   46.061349] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 1204 1250 0x40 0x5
[   46.061352] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 1059 1089 0x40 0x6
[   46.061355] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904 1000 0x40 0x5
[   46.061359] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 1028 1066 0x40 0x5
[   46.061362] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 1028 1066 0x40 0x5
[   46.061365] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 831 0x40 0x6
[   46.061369] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868 900 0x40 0x5
[   46.061372] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 750 0x40 0x5
[   46.061375] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 750 0x40 0x5
[   46.061378] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 750 0x40 0x5
[   46.061381] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 800 0x40 0x5
[   46.061385] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 806 0x40 0xa
[   46.061388] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 0x40 0x5
[   46.061391] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 0x40 0x5
[   46.061394] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0x40 0xa
[   46.061398] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0x40 0xa
[   46.061401] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0x40 0xa
[   46.061404] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0x40 0xa
[   46.061407] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0x40 0xa
[   46.061410] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0x40 0xa
[   46.061414] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0x40 0xa
[   46.061417] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0x40 0x6
[   46.062232] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:463:DP-3]
[   46.062237] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:463:DP-3] disconnected
[   46.062282] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:470:DP-4]
[   46.062285] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:470:DP-4] disconnected
[   46.062326] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:477:DP-5]
[   46.062329] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:477:DP-5] disconnected
[   46.062369] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:484:DP-6]
[   46.062371] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:484:DP-6] disconnected
[   46.895462] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   46.895643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   46.895825] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   46.896274] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   46.983360] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   47.014258] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   47.015371] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   47.023725] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   47.024276] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   47.025597] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   47.025817] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   47.026241] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   47.032237] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[   47.033005] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.033056] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 3 ----------
[   47.033068] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   47.033072] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[   47.033077] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] pipe_ctx dispname=DELL U3225QE
[   47.033081] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   47.033085] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   47.035655] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   47.043722] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.178749] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:504]
[   47.179407] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   47.185642] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.187217] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:504]
[   47.261976] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.262625] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   47.277315] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.294059] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.302510] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.310939] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.319373] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.327791] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.336206] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.343024] warning: `kdeconnectd' uses wireless extensions which will stop working for Wi-Fi 7 hardware; use nl80211
[   47.344609] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.353008] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.361384] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.369781] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.378149] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.419861] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.428225] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.436596] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.445207] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.453286] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.461894] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.469944] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.478304] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.486658] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.495024] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.503368] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.511724] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.520081] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.528421] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.536764] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.545135] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.553463] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.561799] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.570151] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.578490] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.586849] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.595167] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.603516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.620197] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.628521] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.636881] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.641613] Bluetooth: RFCOMM TTY layer initialized
[   47.641621] Bluetooth: RFCOMM socket layer initialized
[   47.641626] Bluetooth: RFCOMM ver 1.11
[   47.645211] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.653530] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.661898] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.670205] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.678524] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.686878] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.695205] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.703542] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.711879] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.720205] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.728532] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.736883] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.745212] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.753546] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.761884] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.770220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.778548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.786880] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.795216] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.803570] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.811873] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.820205] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.828549] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.836885] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.845224] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.853559] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.861899] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.870225] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.878562] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.886904] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.895224] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.903565] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.911909] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.920220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.928557] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.936895] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.945221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.953555] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.961890] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.970233] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.978551] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.986906] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   47.995219] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.003550] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.011892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.020234] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.028543] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.036888] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.045224] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.053548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.061877] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.070221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.078558] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.086876] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.095212] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.103550] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.111885] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.120220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.128554] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.136893] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.145232] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.153566] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.161891] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.170227] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.178559] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.186894] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.195234] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.203575] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.211900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.220237] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.228564] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.236897] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.245231] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.253559] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.261889] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.270257] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.278546] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.286881] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.295203] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.298441] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   48.299942] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   48.303539] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   48.405907] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld] Get ELD : idx=0 ret=36 en=1
[   48.405919] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld] Get ELD : idx=1 ret=0 en=0
[   48.405923] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld] Get ELD : idx=2 ret=0 en=0
[   48.405927] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld] Get ELD : idx=3 ret=0 en=0
[   48.788606] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   50.243173] elogind-daemon[2760]: Session c1 logged out. Waiting for processes to exit.
[   50.243529] elogind-daemon[2760]: Removed session c1.
[   51.731733] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   52.802822] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   53.428519] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.436855] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.445195] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.453532] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.461876] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.470207] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.478565] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.486887] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.495259] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.503572] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.511907] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.520233] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.528575] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.536900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.545237] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.553571] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.561903] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.570298] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.578762] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.586730] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.595006] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.603363] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.611721] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.620070] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.628423] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.636769] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.645120] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.653467] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.661809] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.670155] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.678495] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.686837] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.695179] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.703583] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.711843] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.720180] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.728544] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.736858] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.745199] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.753537] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.761876] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.770208] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.778555] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.786914] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.795198] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.803533] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.811858] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.820188] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.828511] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.836853] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.845204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.853532] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.861878] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.870204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.878542] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.886881] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.895217] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.903552] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.911892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.920235] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.928578] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.936885] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.945234] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.953569] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.961893] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.970227] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.978573] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.986935] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   53.995238] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.003583] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.011889] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.020221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.028774] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.036703] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.045059] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.053415] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.061761] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.070108] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.078624] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.086746] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.095091] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.103439] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.111786] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.120132] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.128477] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.136818] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.145139] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.153504] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.161844] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.170209] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.178531] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.186869] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.195209] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.203542] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.211877] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.220213] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.228544] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.236885] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.245222] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.253554] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.261878] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.270227] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.278557] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.286887] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.295334] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.303479] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.311831] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.320155] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.328495] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.336835] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.345175] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.353516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.361857] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.370195] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.378529] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.386870] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.395185] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   54.395215] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.396106] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   54.503565] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.511835] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.520177] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.528516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.536889] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.553545] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.561900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.570241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.578569] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.586881] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.595220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.603552] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.611880] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.620213] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.628553] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.636890] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.645232] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.653558] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.661892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.670237] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.678577] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.686905] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.695231] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.703589] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.711886] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.720204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.728573] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.736909] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.745424] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.753569] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.761908] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.770505] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.778517] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.786460] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.794833] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.803201] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.811575] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.819924] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.828316] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.836864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.845001] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.853359] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.861693] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.870445] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.878560] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.886531] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.894882] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.903275] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.911640] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.919995] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.928355] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.937226] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.944728] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.953113] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.961478] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.970241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.978569] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.986905] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   54.994871] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.003257] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.011611] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.019975] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.028699] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.036544] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.044892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.053249] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.061615] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.070014] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.078371] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.087252] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.095109] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.103047] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.111454] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.120205] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.128163] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.136912] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.144878] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.153240] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.161605] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.169972] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.178702] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.186538] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.194869] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.203246] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.211721] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.220178] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.228379] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.236911] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.245194] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.253743] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.261534] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.270060] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.278416] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.286605] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.295128] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.303317] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.311810] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.320173] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.328511] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.336853] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.345285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.353465] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.362027] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.370132] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.378590] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.387292] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.394605] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.403017] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.411388] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.419773] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.428152] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.436523] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.444900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.453265] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.461454] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.463522] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   55.464510] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   55.469829] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   55.481644] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   55.742532] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   56.289056] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   56.521663] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   56.622775] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   56.723498] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   57.132012] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   57.399903] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   58.800265] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   59.232002] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   59.801643] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   60.269963] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   60.703276] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   61.345207] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   61.434163] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   61.452432] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   61.841485] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   62.446567] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   62.515332] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   62.555320] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   62.947090] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   63.004653] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   63.097848] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   63.122216] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   63.563780] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   63.928472] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   63.929895] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   72.114098] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   72.556204] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   73.097293] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   73.114476] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   73.557268] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   74.097128] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   74.114279] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   74.556901] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   75.096953] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   75.114982] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   75.371058] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   75.556340] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   75.561129] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   75.569751] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.061274] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.069870] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.096715] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   76.103165] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.111735] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.114041] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   76.120122] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.128119] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.136495] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.144872] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.153252] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.161621] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.169989] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.178359] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.186709] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.195054] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.203416] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.211769] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.220117] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.228475] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.236821] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.245168] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.253514] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.261857] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.270200] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.278537] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.286879] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.295214] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.303562] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.556363] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   76.561903] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.570490] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   76.903417] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.061738] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.070556] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.078309] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.103354] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.111691] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.120056] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.128236] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.136609] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.144996] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.153315] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.161700] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.170497] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.178171] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.186544] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.194922] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.203282] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.211630] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.219994] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.228347] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.236732] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.245097] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.253580] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.261786] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.270114] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.278464] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.286835] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.295544] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.303679] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.311803] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.378381] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.556743] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   77.561554] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.569934] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   77.720193] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.061636] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.070236] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.078344] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.103364] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.111737] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.120122] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.128444] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.136801] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.145113] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.153523] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.161797] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.170150] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.178490] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.186915] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.195201] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.203505] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.211842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.220305] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.228486] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.236845] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.245176] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.253536] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.261860] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.270187] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.278547] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.286883] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.295228] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.303565] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.311910] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.320419] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.561773] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.570883] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   78.577925] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.061148] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.069932] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.078273] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.111551] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.120060] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.128039] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.136425] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.144801] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.153185] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.161564] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.169939] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.178312] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.186648] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.195020] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.203380] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.211738] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.220068] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.228449] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.236799] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.245147] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.253743] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.261704] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.270034] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.278394] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.286745] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.295128] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.303548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.311820] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.320643] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.561845] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.570247] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.578145] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.061697] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.070061] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.078343] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.103241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.111637] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.120394] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.128611] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.136566] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.144925] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.153298] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.161662] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.170582] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.178062] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.186433] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.194838] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.203530] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.211558] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.219933] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.228299] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.236667] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.245029] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.253537] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.261727] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.270062] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.278441] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.286796] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.295139] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.303790] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.311868] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.561842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.563885] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   80.570027] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   80.578542] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.062236] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.069718] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.078111] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.103153] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.111548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.119915] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.128307] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.136851] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.145197] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.153369] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.161894] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.170231] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.178572] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.186907] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.195244] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.203844] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.211919] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.220329] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.228341] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.236673] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.245029] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.253523] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.261731] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.270084] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.278447] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.286611] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.295155] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.303339] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.311871] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.486865] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.561887] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.570063] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.578571] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   81.911730] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.036775] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.061782] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.070488] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.078435] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.103584] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.111613] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.120336] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.128299] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.136802] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.145176] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.153337] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.161862] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.170196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.178542] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.186884] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.195220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.203409] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.211910] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.220252] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.228582] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.236980] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.245223] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.253582] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.261956] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.270524] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.278384] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.286670] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.295035] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.303328] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.311756] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.445098] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.561982] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.570366] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.578391] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   82.653199] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.061557] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.069930] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.078482] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.103341] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.111851] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.120195] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.128543] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.136881] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.145268] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.153516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.161985] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.170373] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.178443] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.186808] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.195141] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.203496] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.211834] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.220027] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.228360] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.236896] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.245236] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.253406] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.262023] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.270047] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.278548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.286713] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.295246] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.303543] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.311996] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.378544] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.556276] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   83.561714] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.570239] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.061740] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.070424] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.097070] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   84.103292] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.111650] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.115300] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   84.120015] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.128374] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.136710] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.145066] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.153418] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.161773] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.170129] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.178478] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.186825] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.195168] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.203528] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.211867] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.220204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.228551] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.236894] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.245231] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.253594] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.261930] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.270269] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.278605] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.286917] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.295275] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.303670] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.556979] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   84.561913] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.570463] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.695266] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.061717] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.070083] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.103461] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.111789] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.114582] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   85.120140] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.128467] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.136838] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.145184] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.153530] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.162262] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.170273] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.178602] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.186885] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.195285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.203554] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.211571] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.220341] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.228230] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.237155] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.244766] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.253132] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.261536] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.269911] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.278283] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.286651] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.295015] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.303414] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.453438] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.557135] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   85.561756] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   85.570484] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.061575] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.070117] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.096922] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   86.103317] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.111834] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.120004] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.128540] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.136914] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.145303] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.153399] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.162105] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.170133] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.178424] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.186603] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.195145] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.203466] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.211841] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.220192] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.228533] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.236875] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.245218] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.253416] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.261914] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.270247] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.278507] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.286932] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.295323] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.303421] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.312094] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.561608] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.570196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.578512] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.612231] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   86.636409] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.061613] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.062285] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   87.070034] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.078343] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.103263] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.111735] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.120096] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.128446] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.136799] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.145143] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.153377] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.161677] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.170038] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.178577] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.186949] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.195351] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.203469] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.212146] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.220013] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.228370] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.236734] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.245084] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.253279] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.261633] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.270175] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.278342] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.286701] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.295060] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.303654] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.311731] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.353466] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.356750] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   87.362192] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.561704] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.570066] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   87.578423] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.061784] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.070178] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.078573] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.103339] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.111659] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.120407] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.128245] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.136619] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.144987] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.153429] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.161705] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.170430] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.178267] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.186642] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.195003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.203680] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.212076] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.220484] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.228029] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.236422] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.244810] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.253423] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.261908] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.269886] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.278243] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.286632] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.295004] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.303433] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.311896] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.561744] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.570079] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   88.578431] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.061958] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.070295] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.103464] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.111854] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.120170] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.128490] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.136834] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.145181] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.153525] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.161876] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.170213] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.178553] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.186897] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.195237] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.203614] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.211937] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.220272] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.228763] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.236957] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.245290] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.253522] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.262212] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.270220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.278246] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.287053] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.294826] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.303452] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.311738] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.556235] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   89.562141] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.569731] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.061486] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.070015] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.096675] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   90.103227] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.111753] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.119927] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.128474] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.136819] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.145171] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.153492] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.161874] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.170273] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.178671] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.187059] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.195083] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.203282] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.211789] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.219987] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.228503] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.236674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.245211] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.253407] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.261913] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.270247] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.278485] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.286936] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.295112] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.303474] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.311970] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.561841] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.570494] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   90.578450] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.061896] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.069988] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.078697] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.103303] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.105888] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   91.111631] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.120175] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.128517] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.136863] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.145206] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.153401] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.161909] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.170091] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.178599] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.186798] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.195287] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.203478] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.211969] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.220297] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.228676] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.237085] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.244952] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.253392] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.261673] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.270040] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.278399] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.286754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.295109] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.303450] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.311871] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.556825] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   91.561830] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   91.570353] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.061818] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.070308] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.097275] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[   92.103460] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.111987] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.120142] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.128745] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.137137] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.145021] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.153221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.161591] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.169950] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.178499] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.186845] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.195193] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.203400] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.211899] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.220235] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.228570] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.236908] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.245249] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.253451] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.261938] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.270333] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.278738] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.286659] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.295165] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.303404] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.311873] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.561952] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.570077] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   92.578433] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.061923] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.070083] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.078619] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.103487] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.111960] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.120301] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.128632] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.136971] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.145294] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.153582] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.161966] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.170146] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.178469] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.187169] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.195130] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.203311] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.211712] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.220202] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.228395] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.236903] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.245255] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.253441] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.261935] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.270276] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.278611] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.286770] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.295300] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.303456] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.311983] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.556783] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   93.561791] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   93.570320] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.062013] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.070389] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.078501] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.111842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.120183] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.128538] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.136736] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.145230] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.153428] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.161923] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.170267] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.178598] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.186762] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.195291] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.203480] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.211799] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.220146] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.228496] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.236845] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.245189] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.253536] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.261878] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.270223] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.278577] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.286907] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.295618] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.303541] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.311614] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.319985] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   94.484160] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   94.485335] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[   94.563298] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   94.784699] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[   95.054369] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   96.556101] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   97.555552] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[   97.574095] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:509]
[   98.055532] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  103.786689] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  103.803385] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  103.828596] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.061754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.070109] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.078772] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.103351] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.111706] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.120067] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.128426] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.136784] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.145137] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.153493] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.161842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.170188] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.178535] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.186880] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.195226] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.203568] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.211910] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.220264] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.228599] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.236917] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.245252] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.253590] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.261938] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.270275] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.278618] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.286949] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.295281] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.303643] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.312159] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.561809] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.570159] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  104.578687] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.061810] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.070162] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.078683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.103511] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.112013] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.120151] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.128484] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.136863] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.145160] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.153555] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.162214] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.170056] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.178355] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.186658] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.195026] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.203386] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.211752] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.220114] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.228475] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.236814] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.245165] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.253517] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.261895] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.270196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.278552] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.286888] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.295226] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.303581] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.311912] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.561987] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.570341] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.578884] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.778377] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.786760] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.061756] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.070107] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.078691] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.103433] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.111758] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.120131] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.128480] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.136831] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.145180] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.153529] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.161881] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.170207] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.178552] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.186898] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.195246] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.203587] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.211930] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.220271] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.228617] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.236945] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.245282] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.253667] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.261946] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.270281] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.278649] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.286982] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.295304] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.303655] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.312009] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.561951] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.570283] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.578791] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.061826] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.070168] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.078886] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.103277] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.111650] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.120012] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.128382] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.136744] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.145096] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.153459] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.161815] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.170166] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.178515] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.186860] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.195214] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.203555] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.211896] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.220263] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.228605] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.236948] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.245257] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.253600] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.261980] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.270272] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.278609] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.287079] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.295192] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.303526] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.312102] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.561755] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.570125] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.578686] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  107.686947] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.061760] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.070291] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.103453] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.111797] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.120168] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.128739] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.136768] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.145130] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.153479] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.161827] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.170401] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.178595] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.186818] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.195317] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.203457] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.212143] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.220427] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.228218] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.236601] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.244987] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.253344] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.261719] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.270086] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.278439] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.286817] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.295172] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.303513] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.311861] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.562510] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.569857] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.578234] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  108.836611] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.019961] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.061543] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.069888] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.078262] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.103321] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.111681] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.120575] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.128128] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.136771] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.144870] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.153232] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.162045] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.170279] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.178270] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.186607] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.195008] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.203369] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.211732] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.220095] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.228417] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.236773] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.245131] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.253485] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.261842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.270185] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.278535] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.286875] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.295253] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.303592] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.312310] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.561804] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.570178] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.578591] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.736662] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  109.970204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.061750] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.070251] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.078698] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.103393] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.111894] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.120240] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.128579] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.136923] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.145264] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.153469] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.161960] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.170098] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.178454] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.186821] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.195189] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.203529] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.211878] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.220230] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.228572] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.237292] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.245339] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.253359] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.261611] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.269992] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.278356] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.286742] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.295103] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.303461] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.311812] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.495430] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.561906] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.570097] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.578471] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  110.686962] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.061958] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.070395] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.078425] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.103844] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.111595] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.119963] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.128310] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.136700] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.145022] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.153390] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.161776] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.170126] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.178502] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.186838] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.195158] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.203538] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.211854] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.220202] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.228548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.236917] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.245791] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.253154] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.255607] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  111.261526] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.269905] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.278270] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.287015] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.295350] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.303379] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.311845] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.561889] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.570198] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.578556] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.061727] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.070046] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.071175] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  112.078421] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.103438] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.111823] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.120604] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.128242] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.136984] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.144951] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.153322] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.161691] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.170238] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.178576] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.186922] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.195259] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.203460] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.211953] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.220293] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.228454] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.236984] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.245323] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.253861] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.261910] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.270364] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.278700] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.286563] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.295122] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.303319] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.311832] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.561910] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.570325] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  112.578719] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.061807] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.070169] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.078516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.103390] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.111897] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.120232] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.128379] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.136757] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.145115] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.153474] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.161826] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.170178] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.178524] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.186874] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.195221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.203568] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.211910] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.220254] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.228596] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.236938] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.245276] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.253616] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.261958] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.270296] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.278634] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.286950] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.295285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.303648] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.311983] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.557528] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  113.561993] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  113.570497] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.062257] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.070389] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.096840] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  114.103286] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.111903] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.114285] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  114.120252] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.128597] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.136948] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.145283] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.153256] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.161989] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.170325] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.178666] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.187035] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.195487] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.203125] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.211889] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.220246] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.228589] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.236965] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.244893] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.253271] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.262009] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.270337] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.278672] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.286635] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.295378] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.303326] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.556596] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  114.561695] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  114.570241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.061775] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.070504] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.097239] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  115.103275] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.111625] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.120410] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.128254] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.136823] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.145158] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.153516] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.161864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.170197] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.178551] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.186899] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.195240] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.203609] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.211917] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.220259] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.228466] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.236958] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.245298] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.253860] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.262013] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.270101] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.278316] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.286648] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.295017] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.303385] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.311933] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.562034] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.570407] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  115.578502] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.061842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.070190] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.078545] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.111693] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.120077] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.128612] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.136777] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.145309] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.153450] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.161793] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.170152] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.178508] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.186857] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.195206] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.203552] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.211928] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.220241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.228590] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.236929] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.245271] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.253609] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.261946] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.270293] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.278839] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.286885] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.295349] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.303908] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.312035] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.320076] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.562194] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.569710] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  116.571963] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  116.578451] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.061698] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.069829] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.078407] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.103434] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.111795] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.120147] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.128503] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.136847] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.145202] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.153443] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.161907] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.170245] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.178591] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.186933] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.195098] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.203451] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.211808] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.220500] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.228364] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.236722] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.245065] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.253421] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.261779] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.270139] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.278474] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.286849] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.295199] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.303546] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.311890] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.556233] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  117.562304] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  117.570120] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.061615] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.070183] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.096334] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  118.103364] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.111719] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.114998] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  118.120083] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.128441] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.136800] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.145155] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.153506] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.161859] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.170206] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.178554] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.186899] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.195245] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.203573] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.211933] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.220273] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.228615] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.236955] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.245294] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.253632] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.261974] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.270310] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.278645] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.286985] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.295319] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.303656] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.556816] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  118.561983] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  118.570527] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.061793] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.070165] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.096186] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  119.103525] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.111866] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.114633] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  119.120215] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.128560] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.136906] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.145250] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.153596] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.161937] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.170280] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.178620] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.186960] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.195299] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.203636] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.211973] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.220314] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.228649] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.236987] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.245321] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.253660] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.261995] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.270329] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.278962] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.286717] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.295083] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.303895] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.328388] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.345083] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.556435] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  119.561600] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  119.570193] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.061675] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.070212] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.097248] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  120.103416] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.111921] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.120263] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.128599] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.136947] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.145285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.153782] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.161859] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.170065] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.178612] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.187003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.195405] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.203509] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.211860] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.220218] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.222502] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  120.228560] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.236724] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.245260] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.253429] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.261967] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.270123] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.278513] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.287010] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.295164] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.304134] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.311788] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.561380] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.569975] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  120.578351] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.061822] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.069889] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.078626] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.103459] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.111857] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.120158] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.128334] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.136876] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.145222] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.153431] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.161784] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.170284] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.178622] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.186959] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.195303] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.203647] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.211973] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.220314] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.228648] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.236811] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.245425] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.253847] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.261754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.269958] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.278323] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.286684] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.295050] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.303392] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.311774] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.556522] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  121.562279] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  121.570046] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.061926] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.069904] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.099067] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  122.103314] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.111869] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.120006] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.128658] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.136709] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.145458] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.153493] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.161824] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.170189] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.178528] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.186873] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.195222] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.203430] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.211926] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.220264] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.228607] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.236951] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.245563] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.253732] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.261870] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.270275] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.278680] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.286702] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.294878] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.303303] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.311836] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.556373] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  122.561654] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  122.570392] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.061647] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.070215] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.096381] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  123.103560] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.111907] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.120247] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.128596] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.136758] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.145297] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.153780] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.161904] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.170322] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.178719] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.187115] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.195138] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.203442] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.211795] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.220151] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.228505] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.236858] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.245204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.253556] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.261898] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.270248] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.278393] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.286953] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.295293] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.303919] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.311912] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.561604] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.569914] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  123.578493] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.061943] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.070330] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.103566] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.111861] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.120215] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.128557] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.136914] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.145252] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.153614] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.161933] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.170272] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.178614] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.186781] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.195317] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.203895] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.211950] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.220111] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.228318] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.236842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.245196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.253369] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.261915] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.270112] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.278466] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.286788] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.295270] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.303484] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.312019] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.545204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.562035] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.570176] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.578492] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.603788] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.670101] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.737022] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.795285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  124.886964] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.061967] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.070132] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.078657] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.103741] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.111992] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.120090] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.128459] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.136818] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.145172] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.153522] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.161854] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.170203] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.178572] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.186897] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.195242] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.203587] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.211932] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.220271] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.228638] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.236958] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.245296] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.253638] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.261978] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.270314] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.278654] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.286990] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.295324] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.303663] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.312402] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.386818] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.469996] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.556510] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  125.561683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.570517] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  125.753410] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.061865] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.069949] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.078287] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.103347] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.112088] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.120001] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.128351] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.136716] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.145081] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.153441] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.161790] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.170159] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.178514] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.186866] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.195214] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.203561] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.211909] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.220253] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.228598] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.236946] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.245283] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.253625] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.261964] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.270299] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.278652] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.286981] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.295322] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.303661] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.312196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.556063] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  126.561829] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.570382] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.061825] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.070465] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.096177] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  127.103606] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.111944] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.115659] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  127.120282] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.128617] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.136959] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.145302] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.153677] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.161971] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.170138] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.178670] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.187013] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.195345] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.203753] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.212055] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.220452] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.228285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.236883] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.245201] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.253551] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.261896] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.270246] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.278448] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.286774] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.295303] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.303676] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.557675] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  127.561814] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  127.570335] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.061815] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.070360] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.096345] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  128.103506] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.111842] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.114152] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  128.120196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.128544] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.136892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.145240] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.153588] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.161933] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.170268] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.178619] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.186959] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.195299] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.203639] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.211983] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.220318] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.228654] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.236992] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.245329] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.253669] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.262005] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.270339] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.278701] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.287619] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.294956] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.298451] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  128.303184] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.561545] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  128.570136] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.061975] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.069942] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.103333] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.111864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.115737] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  129.120218] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.128562] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.136935] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.145082] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.153887] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.161768] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.170168] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.178313] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.186856] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.195193] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.203539] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.211888] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.220232] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.228406] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.236768] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.245124] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.253661] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.261998] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.270158] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.278542] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.287269] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.295674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.302967] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.556784] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  129.561380] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  129.569790] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.061549] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.070080] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.096423] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  130.103270] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.111650] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.114670] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  130.120008] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.128376] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.136740] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.145105] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.153465] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.161819] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.170540] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.178900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.186475] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.194864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.203248] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.211999] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.220365] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.228299] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.237040] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.245182] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.253485] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.261735] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.270245] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.278449] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.286951] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.295322] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.303670] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.370575] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.555913] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  130.561584] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.570131] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.753661] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  130.878491] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.061981] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.070428] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.103308] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.111835] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.114632] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  131.120238] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.128530] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.136873] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.145221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.153420] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.161928] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.170276] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.178618] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.186955] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.195298] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.203678] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.211970] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.220616] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.228216] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.236595] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.244974] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.253348] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.261717] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.270451] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.278338] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.286703] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.295254] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.303592] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.556200] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  131.561770] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.570293] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.661982] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.878665] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.061812] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.070158] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.103528] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.111864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.114694] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  132.120213] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.128563] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.137368] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.144915] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.153292] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.161669] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.170039] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.178412] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.186769] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.195128] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.203485] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.211843] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.220196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.228546] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.236893] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.245229] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.253593] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.261934] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.270281] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.278630] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.286965] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.295303] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.303643] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.557037] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  132.561995] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.570534] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.903487] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  132.912311] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.061743] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.069934] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.072687] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  133.078305] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.103354] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.111891] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.120236] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.128586] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.136931] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.145097] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.153456] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.162174] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.170579] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.178511] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.186496] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.194885] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.203266] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.211644] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.220018] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.228385] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.236752] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.245112] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.253475] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.261828] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.270187] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.278537] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.286887] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.295234] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.303581] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.312003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.556613] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  133.562310] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  133.569997] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.062239] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.069834] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.096359] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  134.103244] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.111600] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.115553] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  134.120004] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.128348] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.136720] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.145085] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.153446] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.161808] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.170163] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.178519] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.186872] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.195222] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.203571] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.211918] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.220263] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.228607] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.236953] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.245513] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.253496] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.262015] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.270199] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.278554] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.286875] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.295401] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.303703] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.556822] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  134.561928] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  134.570196] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.061898] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.070409] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.096597] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:505]
[  135.103864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.111981] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.120057] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.128751] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.137180] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.145054] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.153241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.161624] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.170172] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  135.171456] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[  135.173083] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[  136.044653] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.053120] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.054828] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  136.061599] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.069801] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.078467] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.094923] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.103260] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.111610] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.120030] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.128383] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.136732] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.145089] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.153449] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.161833] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.170188] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.178543] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.186870] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.195213] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.203569] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.211909] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.220259] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.228612] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.236953] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.245290] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.253636] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.261972] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.270312] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.278688] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.286996] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.295336] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.303672] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.312006] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.320339] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.328886] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.345653] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.361752] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.386779] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.403375] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.420174] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.445111] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.462003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.486882] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.503627] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.520247] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.545120] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.561772] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.563970] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  136.570108] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.578669] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.587003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.620419] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.661960] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.687026] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.703635] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.736974] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.753683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.770428] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.795323] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.811943] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.836947] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.853619] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.895098] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.903478] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.911838] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.920476] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.928887] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.931037] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  136.936729] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.945094] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.953347] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.961821] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.970181] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.978530] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.986934] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.995285] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.003463] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.011926] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.020269] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.028665] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.036954] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.045128] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.053602] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.061816] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.070170] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.078836] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.103386] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.111747] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.120121] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.128470] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.136841] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.145193] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.153548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.162249] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.170379] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.178747] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.187134] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.195596] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.203012] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.205352] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  137.211843] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.220146] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.228117] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.236536] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.244918] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.253289] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.261674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.270044] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.278413] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.286774] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.295135] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.303495] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.312028] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.562086] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.570162] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.572013] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  137.578677] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.686844] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.770173] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.778538] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.786887] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.795593] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.803359] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.812316] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.820171] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.828511] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.836863] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.845219] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.853202] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.861592] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.869969] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.878340] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.886892] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.895302] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.903743] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.911934] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.920223] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.928569] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.936918] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.945262] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.953911] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.961790] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.970098] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.978497] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.986861] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  137.995158] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.003503] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.011860] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.020049] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.028582] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.036930] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.045123] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.053624] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.061970] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.070154] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.078665] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.087006] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.095165] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.103519] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.111866] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.120221] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.128568] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.136916] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.145262] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.153607] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.161951] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.170294] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.178637] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.186978] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.195318] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.203658] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.212363] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.220370] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.221716] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  138.228795] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.237172] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.244815] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.253204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.261963] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.269931] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.278309] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.286683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.295054] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.303419] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.311964] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.320256] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.328648] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.336988] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.345323] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.353667] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.362003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.370389] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.378643] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.386982] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.395324] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.403496] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.411839] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.420193] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.428931] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.436828] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.445222] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.453535] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.461877] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.470232] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.478634] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.486918] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.495316] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.503669] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.511934] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.553683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.561778] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.570134] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.578900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.595204] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.611829] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.636848] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.653362] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.661961] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.678578] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.695351] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.712101] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.736981] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.753404] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.770097] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.803696] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.820314] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.845361] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.862094] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.886935] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.903493] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.920308] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.945258] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.961937] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  138.986947] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.003759] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.036936] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.053627] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.061747] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.070099] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.070398] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  139.078460] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.095152] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.103476] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.111850] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.120220] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.128569] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.136918] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.145264] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.153611] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.161954] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.170297] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.178639] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.186980] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.195321] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.203659] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.212004] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.220337] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.228674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.237385] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.245011] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.253383] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.261749] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.270113] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.278483] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.286830] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.295185] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.303539] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.311889] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.436911] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.445265] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.453598] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.462447] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.470250] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.478243] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.486621] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.495058] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.503386] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.511791] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.520437] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.528429] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.536745] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.545097] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.553448] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.561799] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.570156] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.578548] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.586931] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.595316] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.603754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.612123] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  139.620574] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.061840] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.069928] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.078467] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.103400] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.111663] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.120052] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.128406] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.136767] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.145139] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.153507] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.161866] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.170208] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.178546] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.186907] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.195272] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.203598] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.211942] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.220266] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.228629] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.236952] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.245321] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.253638] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.262003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.270336] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.278675] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.287012] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.295353] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.303682] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.312064] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.320461] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.328916] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.345046] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.361754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.370363] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.386986] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.403453] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.420179] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.428674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.445206] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.461886] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.470482] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.486965] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.503815] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.520016] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.528533] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.545408] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.561730] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.570085] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.578435] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.586943] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.603658] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.628732] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.645297] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.662164] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.663040] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  140.670250] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.686841] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.745024] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.761721] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.786965] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.803832] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.945387] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  140.961633] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.061670] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.063045] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:502]
[  141.070036] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.078579] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.103430] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.111781] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.120140] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.128496] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.136853] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.145209] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.153558] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.162259] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.170400] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.178726] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.187038] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.195375] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.203353] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.212111] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.220513] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.228907] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.236727] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.244721] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.253121] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.261777] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.269877] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.270410] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:506]
[  141.271355] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:508]
[  141.488832] elogind-daemon[2760]: The system will suspend now!
[  141.490611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[  141.490745] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[  141.490886] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[  141.495867] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[  141.503430] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for_crtc] VRR: cfg vrr_enabled=0 vrr_supported=1 fs_capable=1 vrefresh=120 min=48 max=120 state=2
[  141.503455] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.503484] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 3 ----------
[  141.503495] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  141.503501] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.503506] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] pipe_ctx dispname=DELL U3225QE
[  141.503510] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  141.503515] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  141.511799] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.520146] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.528484] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.536888] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.545211] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.553579] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.561893] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.570238] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.578601] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.586941] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.595276] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.603629] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.611978] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.620346] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.628681] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.637019] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.645356] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.653701] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.662026] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.670362] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.678707] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.687050] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.695344] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.702148] r8169 0000:05:00.0 enp5s0: Link is Down
[  141.703675] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.712055] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.720333] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.728694] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.737024] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.745356] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.753685] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.755465] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling DRM crtc: 411
[  141.755481] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_state 0x000000003853cb85
[  141.759062] PM: suspend entry (deep)
[  141.762018] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763290] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling DRM crtc: 411
[  141.763307] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_state 0x00000000f5854306
[  141.763326] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763332] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763337] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763343] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763348] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763353] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763358] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763364] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763369] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763374] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  141.763438] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_streams: 0 streams
[  141.763476] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] link_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  141.763535] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update]     pipe topology update
[  141.763540] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update]   ________________________
[  141.763544] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         slice0  stream0|
[  141.763549] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0----OTG0----|
[  141.763555] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx]  |________________________|
[  141.763566] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 to 0 segments
[  141.763574] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] Reset mpcc for pipe 0
[  141.771408] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT taking a while: 3ms in mpc2_assert_idle_mpcc line:475
[  141.771430] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Power gated front end 0
[  141.771436] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_end] Power down front end 0
[  141.771460] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 to 0 segments
[  141.777897] Filesystems sync: 0.018 seconds
[  141.779741] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT taking a while: 3ms in optc314_disable_crtc line:141
[  141.779756] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_off pipe_ctx dispname=DELL U3225QE signal=20 link=3 sink_count=0
[  141.779797] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  141.789270] Freezing user space processes
[  141.843563] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux hw bus 3: 0x00600 AUX <- (ret=  1) 02
[  141.843578] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output] dcn31_link_encoder_disable_output: enc_id(4)
[  141.844249] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FEC at link encoder inst 1
[  141.844838] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux hw bus 3: 0x00120 AUX <- (ret=  1) 00
[  141.845439] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux hw bus 3: 0x00160 AUX <- (ret=  1) 00
[  141.845443] amdgpu 0000:72:00.0: [drm:dm_helpers_dp_write_dsc_enable] SST_DSC Send DSC disable to SST RX
[  141.845460] amdgpu 0000:72:00.0: [drm:dsc2_disconnect] disconnect DSC 0
[  141.845467] amdgpu 0000:72:00.0: [drm:dsc2_disable] disable DSC 0
[  141.845483] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset back end for pipe 0, tg:0
[  141.845490] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] link_enc_cfg_set_transient_mode: current_state(00000000fee6afc3) mode(1)
[  141.845499] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update]     pipe topology update
[  141.845504] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update]   ________________________
[  141.845506] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx]  |________________________|
[  141.846137] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_streams Finished.
[  141.846149] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 0 ----------
[  141.846154] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  141.846158] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846162] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 1 ----------
[  141.846165] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  141.846169] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846172] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 2 ----------
[  141.846175] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  141.846179] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846182] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 3 ----------
[  141.846186] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  141.846189] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846193] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] pipe_ctx dispname=DELL U3225QE
[  141.846196] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 4 ----------
[  141.846199] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  141.846202] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846206] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 5 ----------
[  141.846209] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  141.846213] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 6 ----------
[  141.846219] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  141.846223] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846226] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 7 ----------
[  141.846229] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  141.846233] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  141.846239] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notify ELD: 0
[  141.846248] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld] Get ELD : idx=0 ret=0 en=0
[  141.849750] Freezing user space processes completed (elapsed 0.060 seconds)
[  141.849759] OOM killer disabled.
[  141.849761] Freezing remaining freezable tasks
[  141.851037] Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
[  141.851069] printk: Suspending console(s) (use no_console_suspend to debug)
[  141.852861] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  141.854321] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: ret=0
[  141.854336] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=0
[  141.857867] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  141.860133] queueing ieee80211 work while going to suspend
[  141.862637] Bluetooth: hci0: ACL packet for unknown connection handle 512
[  141.922940] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  141.923183] ata2.00: Entering standby power mode
[  141.964467] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  141.964890] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  141.993358] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  142.012922] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  143.252344] PM: suspend devices took 1.400 seconds
[  143.452906] thunderbolt 0000:71:00.0: suspending...
[  143.452909] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  143.453584] thunderbolt 0000:71:00.0: deactivating Video path from 0:10 to 1:13
[  143.454069] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  143.454127] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:10 to 1:13
[  143.454536] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:13 to 0:10
[  143.455042] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth group 1
[  143.455451] thunderbolt 0000:71:00.0: 0: released DP resource for port 10
[  143.455456] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming unused bandwidth
[  143.455684] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000/36000 Mb/s
[  143.455812] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000/36000 Mb/s
[  143.455863] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available bandwidth 36000/36000 Mb/s
[  143.455993] thunderbolt 0000:71:00.0: 0: suspending switch
[  143.455995] thunderbolt 0000:71:00.0: 1: suspending switch
[  143.455997] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  143.456626] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  143.457681] thunderbolt 0000:71:00.0: suspend finished
[  143.457683] thunderbolt 0000:71:00.0: stopping RX ring 0
[  143.457687] thunderbolt 0000:71:00.0: disabling interrupt at register 0x38200 bit 21 (0x200001 -> 0x1)
[  143.457697] thunderbolt 0000:71:00.0: stopping TX ring 0
[  143.457700] thunderbolt 0000:71:00.0: disabling interrupt at register 0x38200 bit 0 (0x1 -> 0x0)
[  143.457709] thunderbolt 0000:71:00.0: control channel stopped
[  143.645702] ACPI: PM: Preparing to enter system sleep state S3
[  143.782763] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  143.956182] ACPI: PM: Saving platform NVS memory
[  143.956382] Disabling non-boot CPUs ...
[  143.958659] smpboot: CPU 15 is now offline
[  143.961272] smpboot: CPU 14 is now offline
[  143.963385] smpboot: CPU 13 is now offline
[  143.965303] smpboot: CPU 12 is now offline
[  143.967234] smpboot: CPU 11 is now offline
[  143.969170] smpboot: CPU 10 is now offline
[  143.971116] smpboot: CPU 9 is now offline
[  143.973048] smpboot: CPU 8 is now offline
[  143.973446] Spectre V2 : Update user space SMT mitigation: STIBP off
[  143.974957] smpboot: CPU 7 is now offline
[  143.976721] smpboot: CPU 6 is now offline
[  143.978548] smpboot: CPU 5 is now offline
[  143.980318] smpboot: CPU 4 is now offline
[  143.982220] smpboot: CPU 3 is now offline
[  143.984332] smpboot: CPU 2 is now offline
[  143.986181] smpboot: CPU 1 is now offline
[  143.987154] ACPI: PM: Low-level resume complete
[  143.987183] ACPI: PM: Restoring platform NVS memory
[  144.067358] AMD-Vi: Virtual APIC enabled
[  144.169703] AMD-Vi: Virtual APIC enabled
[  144.169750] LVT offset 0 assigned for vector 0x400
[  144.170362] Enabling non-boot CPUs ...
[  144.170387] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  144.173061] CPU1 is up
[  144.173078] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  144.175697] CPU2 is up
[  144.175712] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  144.178468] CPU3 is up
[  144.178499] smpboot: Booting Node 0 Processor 4 APIC 0x8
[  144.181168] CPU4 is up
[  144.181193] smpboot: Booting Node 0 Processor 5 APIC 0xa
[  144.183869] CPU5 is up
[  144.183892] smpboot: Booting Node 0 Processor 6 APIC 0xc
[  144.186538] CPU6 is up
[  144.186562] smpboot: Booting Node 0 Processor 7 APIC 0xe
[  144.189348] CPU7 is up
[  144.189374] smpboot: Booting Node 0 Processor 8 APIC 0x1
[  144.192167] Spectre V2 : Update user space SMT mitigation: STIBP always-on
[  144.192202] CPU8 is up
[  144.192226] smpboot: Booting Node 0 Processor 9 APIC 0x3
[  144.194382] Spurious APIC interrupt (vector 0xFF) on CPU#9, should never happen.
[  144.194944] CPU9 is up
[  144.194964] smpboot: Booting Node 0 Processor 10 APIC 0x5
[  144.197089] Spurious APIC interrupt (vector 0xFF) on CPU#10, should never happen.
[  144.197782] CPU10 is up
[  144.197822] smpboot: Booting Node 0 Processor 11 APIC 0x7
[  144.199953] Spurious APIC interrupt (vector 0xFF) on CPU#11, should never happen.
[  144.200517] CPU11 is up
[  144.200541] smpboot: Booting Node 0 Processor 12 APIC 0x9
[  144.202668] Spurious APIC interrupt (vector 0xFF) on CPU#12, should never happen.
[  144.203239] CPU12 is up
[  144.203263] smpboot: Booting Node 0 Processor 13 APIC 0xb
[  144.205391] Spurious APIC interrupt (vector 0xFF) on CPU#13, should never happen.
[  144.205969] CPU13 is up
[  144.205993] smpboot: Booting Node 0 Processor 14 APIC 0xd
[  144.208130] Spurious APIC interrupt (vector 0xFF) on CPU#14, should never happen.
[  144.208858] CPU14 is up
[  144.208895] smpboot: Booting Node 0 Processor 15 APIC 0xf
[  144.211031] Spurious APIC interrupt (vector 0xFF) on CPU#15, should never happen.
[  144.211639] CPU15 is up
[  144.213336] ACPI: PM: Waking up from system sleep state S3
[  144.628510] thunderbolt 0000:71:00.0: control channel starting...
[  144.628514] thunderbolt 0000:71:00.0: starting TX ring 0
[  144.628522] thunderbolt 0000:71:00.0: enabling interrupt at register 0x38200 bit 0 (0x0 -> 0x1)
[  144.628524] thunderbolt 0000:71:00.0: starting RX ring 0
[  144.628530] thunderbolt 0000:71:00.0: enabling interrupt at register 0x38200 bit 21 (0x1 -> 0x200001)
[  144.628538] thunderbolt 0000:71:00.0: resuming...
[  144.628539] thunderbolt 0000:71:00.0: 0: resuming switch
[  144.628541] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0, up port: 5)
[  144.628650] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  144.629986] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  144.630028] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wake: no, disconnection wake: no
[  144.631516] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wake: no, disconnection wake: no
[  144.631524] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  144.634143] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional mode
[  144.634226] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  144.634307] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (state: 2)
[  144.634474] thunderbolt 0000:71:00.0: 1: resuming switch
[  144.634580] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1, up port: 1)
[  144.634769] thunderbolt 0000:71:00.0: 1: link: USB4
[  144.634771] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  144.634994] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  144.635045] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection wake: no, disconnection wake: no
[  144.635097] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wake: no, disconnection wake: no
[  144.635101] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  144.635364] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  144.636148] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[  144.639590] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional mode
[  144.639699] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  144.639706] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-directional, HiFi requested
[  144.640026] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-directional, HiFi
[  144.640464] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (state: 2)
[  144.641669] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[  144.642226] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  144.643537] thunderbolt 0000:71:00.0: 1: link width set to symmetric, dual lanes
[  144.644266] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  144.644269] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  144.644271] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-directional, HiFi requested
[  144.644359] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=0x0cc64000
[  144.644362] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=0x00009791
[  144.644364] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=0x00100000
[  144.644719] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x97910cc6
[  144.645590] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-directional, HiFi
[  144.646925] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  144.646931] thunderbolt 0000:71:00.0: deactivating USB3 Down path from 0:8 to 1:16
[  144.647064] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:16 to 0:8
[  144.647244] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating initial bandwidth 9000/9000 Mb/s
[  144.647761] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, scale 0
[  144.648173] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:8 to 1:16
[  144.648323] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  144.648325] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 => Out port: 1 Out HopID: 8
[  144.648327] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Credits: 0 Drop: 0 PM: 0
[  144.648329] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counter index: 2047
[  144.648330] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 Shared Buffer (In/Eg): 0/0
[  144.648332] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.648526] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  144.648528] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 => Out port: 16 Out HopID: 8
[  144.648529] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Credits: 14 Drop: 0 PM: 0
[  144.648531] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counter index: 2047
[  144.648532] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 Shared Buffer (In/Eg): 0/0
[  144.648534] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.648612] thunderbolt 0000:71:00.0: USB3 Down path activation complete
[  144.648613] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16 to 0:8
[  144.648715] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  144.648717] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 => Out port: 1 Out HopID: 8
[  144.648718] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Credits: 2 Drop: 0 PM: 0
[  144.648720] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Counter index: 2047
[  144.648721] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1 Shared Buffer (In/Eg): 0/0
[  144.648722] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.648929] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  144.648932] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 => Out port: 8 Out HopID: 8
[  144.648934] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Credits: 64 Drop: 0 PM: 0
[  144.648937] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counter index: 2047
[  144.648939] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 Shared Buffer (In/Eg): 0/0
[  144.648941] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.649036] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  144.649196] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  144.649199] thunderbolt 0000:71:00.0: deactivating PCIe Down path from 0:6 to 1:9
[  144.649325] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:9 to 0:6
[  144.649578] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:6 to 1:9
[  144.649744] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  144.649746] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 => Out port: 1 Out HopID: 11
[  144.649749] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Credits: 0 Drop: 0 PM: 0
[  144.649751] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counter index: 2047
[  144.649754] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 Shared Buffer (In/Eg): 0/0
[  144.649756] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.649950] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  144.649953] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 => Out port: 9 Out HopID: 8
[  144.649955] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Credits: 32 Drop: 0 PM: 0
[  144.649958] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counter index: 2047
[  144.649960] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 Shared Buffer (In/Eg): 0/0
[  144.649963] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.650021] thunderbolt 0000:71:00.0: PCIe Down path activation complete
[  144.650023] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 to 0:6
[  144.650130] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  144.650133] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 => Out port: 1 Out HopID: 10
[  144.650135] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Credits: 7 Drop: 0 PM: 0
[  144.650138] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counter index: 2047
[  144.650140] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 Shared Buffer (In/Eg): 0/0
[  144.650142] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.650350] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  144.650352] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 => Out port: 6 Out HopID: 8
[  144.650354] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Credits: 64 Drop: 0 PM: 0
[  144.650357] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counter index: 2047
[  144.650359] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 Shared Buffer (In/Eg): 0/0
[  144.650362] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x0 Unknown3: 0x0
[  144.650455] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  144.650603] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 100ms
[  144.756399] thunderbolt 0000:71:00.0: resume finished
[  144.756456] thunderbolt 0000:71:00.0: 0:1: got plug event for connected port, ignoring
[  144.756489] thunderbolt 0000:71:00.0: 0:2: got plug event for connected port, ignoring
[  144.756657] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available after hotplug
[  144.756663] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pairs:
[  144.756666] thunderbolt 0000:71:00.0: no suitable DP IN adapter available, not tunneling
[  144.756675] thunderbolt 0000:71:00.0: hotplug event for upstream port 1:2 (unplug: 0)
[  144.756681] thunderbolt 0000:71:00.0: hotplug event for upstream port 1:2 (unplug: 1)
[  144.756685] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconnected port, ignoring
[  144.940346] pci 0000:00:00.0: enhanced atomics disabled
[  144.941557] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  144.942101] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table at 0x000000807FD00000).
[  144.942127] amdgpu 0000:72:00.0: PSP is resuming...
[  144.943140] nvme nvme0: D3 entry latency set to 10 seconds
[  144.947890] nvme nvme0: 16/0/0 default/read/poll queues
[  144.965559] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 for PSP TMR
[  145.267926] ata3: SATA link down (SStatus 0 SControl 300)
[  145.268845] ata1: SATA link down (SStatus 0 SControl 300)
[  145.268921] ata4: SATA link down (SStatus 0 SControl 300)
[  145.426106] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  145.432774] sd 1:0:0:0: [sda] Starting disk
[  145.439486] ata2.00: configured for UDMA/133
[  145.594330] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not available
[  145.603097] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not available
[  145.603099] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay ta ucode is not available
[  145.603102] amdgpu 0000:72:00.0: SMU is resuming...
[  145.628845] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  145.636937] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: version=0x08006500
[  145.636968] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox: dmub outbox notifications enabled
[  145.637165] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.637815] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.638460] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.639105] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.639752] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.640399] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.641046] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.641693] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.642340] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.642987] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.643634] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.644281] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.644928] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.645575] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.646222] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.646869] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.647516] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.648162] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.648809] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.649456] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.650103] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.650750] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.651397] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.652043] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.652690] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.653337] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.653984] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.654631] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.655278] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.655924] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.656571] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.657218] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.657222] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux hw bus 3: Too many retries, giving up. First error: -5
[  145.657229] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux hw bus 3: 0xf0000 AUX -> (ret= -5)
[  145.657234] amdgpu 0000:72:00.0: [drm] *ERROR* lttpr_caps phy_repeater_cnt is 0x0, forcing it to 0x80.
[  145.657237] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] lttpr_caps forced phy_repeater_cnt = 128
[  145.657243] amdgpu 0000:72:00.0: [drm] *ERROR* LTTPR count is nonzero but invalid lane count reported. Assuming no LTTPR present.
[  145.657245] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_present = 0
[  145.657283] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.657930] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.658577] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.659224] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.659871] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.660518] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.661164] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.661811] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.662458] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.663105] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.663752] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.664398] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.665045] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.665692] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.666339] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.666986] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.667632] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.668273] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.668914] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.669554] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.670195] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.670836] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.671476] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.672117] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.672758] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.673398] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.674039] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.674680] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.675320] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.675961] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.676602] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.677243] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transfer fail:4
[  145.677247] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux hw bus 3: Too many retries, giving up. First error: -5
[  145.677251] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux hw bus 3: 0x00600 AUX -> (ret= -5)
[  145.677593] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IRQ: early resume
[  145.677608] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=0, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000000000000 edid same=0
[  145.677615] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=0 is_local_sink_detect_success=1 pre_link_type=0 link_type=0
[  145.677621] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=0: dc_sink didn't change.
[  145.677628] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=1, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000000000000 edid same=0
[  145.677633] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=1 is_local_sink_detect_success=1 pre_link_type=0 link_type=0
[  145.677637] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=1: dc_sink didn't change.
[  145.677643] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=2, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000000000000 edid same=0
[  145.677648] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=2 is_local_sink_detect_success=1 pre_link_type=0 link_type=0
[  145.677653] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=2: dc_sink didn't change.
[  145.677658] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=3, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000079005480 edid same=0
[  145.677663] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=3 is_local_sink_detect_success=1 pre_link_type=1 link_type=0
[  145.677669] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=3: dc_sink didn't change.
[  145.677688] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_status(0)
[  145.677702] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_status(0)
[  145.677706] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=4, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000000000000 edid same=0
[  145.677711] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=4 is_local_sink_detect_success=1 pre_link_type=0 link_type=0
[  145.677716] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=4: dc_sink didn't change.
[  145.677727] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_status(0)
[  145.677740] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_status(0)
[  145.677744] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=5, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000000000000 edid same=0
[  145.677749] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=5 is_local_sink_detect_success=1 pre_link_type=0 link_type=0
[  145.677754] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=5: dc_sink didn't change.
[  145.677765] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_status(0)
[  145.677778] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_status(0)
[  145.677782] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=6, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000000000000 edid same=0
[  145.677787] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=6 is_local_sink_detect_success=1 pre_link_type=0 link_type=0
[  145.677791] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=6: dc_sink didn't change.
[  145.677803] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_status(0)
[  145.677816] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_status(0)
[  145.677820] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=7, dc_sink_in=0000000000000000 is now Disconnected prev_sink=0000000000000000 edid same=0
[  145.677825] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_index=7 is_local_sink_detect_success=1 pre_link_type=0 link_type=0
[  145.677829] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_detect] DCHPD: connector_id=7: dc_sink didn't change.
[  145.677900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677905] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677908] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677911] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677915] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677918] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677921] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677924] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677928] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677931] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.677938] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 0 ----------
[  145.677942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  145.677946] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.677951] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 1 ----------
[  145.677954] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  145.677958] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.677962] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 2 ----------
[  145.677966] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  145.677970] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.677974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 3 ----------
[  145.677977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  145.677981] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.677985] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 4 ----------
[  145.677989] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  145.677993] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.677997] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 5 ----------
[  145.678000] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  145.678004] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.678008] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 6 ----------
[  145.678012] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  145.678016] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.678019] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 7 ----------
[  145.678023] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  145.678027] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.678044] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[0]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678050] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[1]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678054] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[2]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[3]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[4]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678066] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[5]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678069] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[6]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678073] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[7]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678077] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] LINK_DUMP[8]: local_sink=0000000000000000 type=0 sink_signal=0 sink_count=0 edid_name=n/a mst_capable=0 mst_alloc_streams=0
[  145.678082] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ: resume
[  145.678106] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generating hotplug event
[  145.678132] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[  145.678135] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hub 0
[  145.678137] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on hub 0
[  145.678139] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on hub 0
[  145.678141] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on hub 0
[  145.678143] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on hub 0
[  145.678145] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on hub 0
[  145.678147] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on hub 0
[  145.678150] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on hub 0
[  145.678152] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on hub 0
[  145.678154] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  145.678156] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 on hub 8
[  145.678158] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub 8
[  145.678160] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 on hub 0
[  145.681506] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=0
[  145.681512] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=0
[  145.681516] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=0
[  145.681520] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generating hotplug event
[  145.681530] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=0
[  145.691031] PM: resume devices took 0.750 seconds
[  145.691374] OOM killer enabled.
[  145.691377] Restarting tasks: Starting
[  145.691966] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  145.692136] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  145.693194] Restarting tasks: Done
[  145.693214] efivarfs: resyncing variable state
[  145.698503] efivarfs: finished resyncing variable state
[  145.716774] PM: suspend exit
[  145.718699] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event trb
[  145.731837] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:431:HDMI-A-1]
[  145.731853] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  145.731923] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:441:HDMI-A-2]
[  145.731927] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  145.731978] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:448:DP-1]
[  145.731982] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:448:DP-1] disconnected
[  145.732033] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:456:DP-2]
[  145.732046] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:456:DP-2] status updated from connected to disconnected
[  145.732050] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:456:DP-2] disconnected
[  145.732054] amdgpu 0000:72:00.0: [drm:drm_edid_connector_update] [CONNECTOR:456:DP-2] EDID changed, epoch counter 4
[  145.732122] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:463:DP-3]
[  145.732126] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:463:DP-3] disconnected
[  145.732172] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:470:DP-4]
[  145.732175] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:470:DP-4] disconnected
[  145.732222] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:477:DP-5]
[  145.732226] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:477:DP-5] disconnected
[  145.732283] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:484:DP-6]
[  145.732287] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:484:DP-6] disconnected
[  145.735241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735256] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735259] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735261] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735264] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735266] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735269] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735271] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735274] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735276] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  145.735286] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 0 ----------
[  145.735290] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  145.735294] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.735297] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 1 ----------
[  145.735300] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  145.735303] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.735306] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 2 ----------
[  145.735309] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  145.735312] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.735315] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 3 ----------
[  145.735317] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 3 connect_status: 2 dpms: 3
[  145.735320] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.735323] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 4 ----------
[  145.735326] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  145.735329] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.735332] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 5 ----------
[  145.735335] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  145.735338] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.735341] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 6 ----------
[  145.735343] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  145.735346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.735349] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] -------------- i : 7 ----------
[  145.735352] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  145.735355] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HDCP_DM] state protection old: 0 new: 0
[  145.739580] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:431:HDMI-A-1]
[  145.739591] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  145.739652] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:441:HDMI-A-2]
[  145.739656] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  145.739709] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:448:DP-1]
[  145.739713] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:448:DP-1] disconnected
[  145.739765] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:456:DP-2]
[  145.739768] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:456:DP-2] disconnected
[  145.739816] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:463:DP-3]
[  145.739820] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:463:DP-3] disconnected
[  145.739869] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:470:DP-4]
[  145.739872] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:470:DP-4] disconnected
[  145.739921] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:477:DP-5]
[  145.739925] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:477:DP-5] disconnected
[  145.739973] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:484:DP-6]
[  145.739976] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector_modes] [CONNECTOR:484:DP-6] disconnected
[  145.766103] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] i2x tail    0x2d000
[  145.766129] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] i2x head    0x2d004
[  145.766147] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] i2x ringbuf 0x3d000
[  145.766165] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] i2x rsize   0x400
[  145.766182] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] x2i tail    0x2c000
[  145.766199] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] x2i head    0x2c004
[  145.766217] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] x2i ringbuf 0x3c000
[  145.766234] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] x2i rsize   0x400
[  145.766251] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] x2i chann index 0xe
[  145.766268] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxdna]] mailbox protocol major 0x5
[  145.766285] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdna]] mailbox protocol minor 0x8
[  145.766597] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amdxdna]] update time quota not support, skipped
[  145.786095] r8169 0000:05:00.0 enp5s0: PHY [r8169-0-500:00] driver [Realtek Internal NBASE-T PHY] (irq=MAC)
[  145.806479] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU clock 960, H clock 1800
[  145.806805] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]] Query AIE version - major: 1 minor: 1 completed
[  145.806943] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [amdxdna]] Register addr 0x19c110000 size 0x2000
[  145.806968] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [amdxdna]] Register addr 0x19c112000 size 0x2000
[  145.806989] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [amdxdna]] Register addr 0x19c114000 size 0x2000
[  145.807008] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [amdxdna]] Register addr 0x19c116000 size 0x2000
[  145.807026] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [amdxdna]] Async event count 4, buf total size 0x8000
[  145.807045] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Resume done ret 0
[  151.166824] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware suspended
[  151.226548] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU clock 400, H clock 800
[  151.246378] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Suspend done ret 0
[  152.073329] r8169 0000:05:00.0 enp5s0: configuring for phy/internal link mode
[  155.165180] r8169 0000:05:00.0 enp5s0: Link is Up - 1Gbps/Full - flow control off
[  159.276232] elogind-daemon[2760]: New session 3 of user achim.

--nextPartg8uDxSPORvepy6Ynj_WhJg--



