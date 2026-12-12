Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095521;
	b=g3pGNcMIO/xBWBP60v3Ep8doIu79RW78tNjVjFtBUCPzSU0EqmIiftGaA+UkruUtQ6mC
	 dzBgFQu1hikpe16xNQWm/yGhhxSZARMdnoiJEaAMNgtZzvzSSouczvFc0wBV0UajHFmmN
	 au+JBqZ3kFfrboVki6K8QLPsN83NqmqVz6b/0c0jSoozPlbfd9HbWmx8iRJreh/7ZFTy4
	 SYrPcr/3Wdpk3SNB6MXlxriO4S74GCjRjo5f16p7lrPCbhh6hUXNKvsFPlYOB+CGk+CIB
	 nMiB2F21MOU+Tmk2s/M6pERrdhbueqfBMKBIUrNZjN7f/FLHf/k9+GzNprmfmoai9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095521;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=NxipEFxEkUPaP7sc8qiCXEYkrQpqprUgsuP9Ig1QnDc=;
	b=mevFSmBm0YHbZxZb3g7zsESGLsSyNbSJ+/ULTg9D4WP0NEKg/KEx5Ft3/Ki4x9oQp4h+
	 3o+4tjHItAON6bE5YidPefKWqZ50bd5SY1qJk4YP09pEkxzowVcOO/AAwlqQG6HjtnBMO
	 GdKtuP1vnOR7VX5huSJPuyimvz1RjHd3mg+zlcrt8AbcI3TDOvTvsDuzUTDczkLpfow0o
	 PJUN9lhRWhLgHxnGUrMsjhI8fbYbtWGkaQk3dUYW6san77Tu38dPckMeyq47fdJwMSpjo
	 PmBTpinN7RkdOdczlLnomoYUxssX5NFYos6ypj8v3SuKJovhMZBxrIgg/LxI3uTRUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=B0C7CtfK;
	arc=none smtp.remote-ip=212.227.17.13
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325EF606A681
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 17:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325EF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=B0C7CtfK
DKIM2-Signature:  i=1; m=1; t=1797095517;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:f0VhGxz3JrcIbUIhSMLyk4QNO/Ro
   4IxYLeMljmcJZBBMUfGLZwikdCdFuYa/P2hqSB8q64jn8nqWzG/ZEZXDlz/RYg/I8aZvxp7WkLz
   ZEXi0SWLq3CjP34sbBPZDzZ6bzMMBsRplrv0jxibJ0WveuU9gcYTOQyQViI0bCMQXIYfKX+Qp0Y
   L9XlX7cXMqi4GR5gEJnbBkHzVFz7ewkdSV8grtXYGtRohbVpaYHnn1O4a/lliF430XXWbqgxCdf
   a9xB30HAjnmV1jzHR3WXoF3g0GUc01ZWsNhSDHhCXsOByxaD/uOaKlFfNvBtMzoa3VreHTyzyBL
   zR/+JR4KGDX6Aw==;
Message-Instance:  m=1;
 h=sha256:
   XlsFwU5L6hwmUg5DbJjpgoCyqsAMRUNPWvAcxvKzDLk=:
   NxipEFxEkUPaP7sc8qiCXEYkrQpqprUgsuP9Ig1QnDc=,
  sha512:
   6mxt6OxOYy8kTPOpF7bB/lzrdXOAA2c3qyG3cWPNQzXVxQYg2CNMdzxkoOaf3YL5UPfgDdx0I+aD91f74egJzw==:
   mK6JJm5XHHE8UqzZfKkmJJQzNAuwpjUc7EaOvMKMIGPlx6f8kcchOQ02lQUr34TyZKh8ICZFImx3zJWKr9VZTA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1797095499; x=1797700299;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=NxipEFxEkUPaP7sc8qiCXEYkrQpqprUgsuP9Ig1QnDc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=B0C7CtfKUZH+XYjdOCjy6IRkkHJkWSmLVK65uL1TyXbZmb/crAE0vq2PZ10+YPaL
	 sdXOok4k0ClqmmYmmnGB9z2unz2BdFcRSNyeufAtkvoJTf1t+CyM11v54wpD5wtu3
	 OWpYBddY6etN3Suy8iDf4L+S8friwDh7xkkyKk6jiKp3gz14bCat0O1gOUos1mji8
	 pumKCa+cybXtj4sUk4SrBjz9i/tIB3Uvktdxa4ZdBs9Us2u3k77YNvv/g79sIqIdH
	 1E8CoQvQpRH5RSTbyL2+wf7pxBTByQmK07TwcrJVWD8cl6Ay2Pzc2WB7BPJthepFa
	 MErNF6XxvpfKbIRYqA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MgNtR-1y469F3AIp-00kXW0; Sat, 12
 Dec 2026 18:11:38 +0100
Message-ID: <3fe3cc75-e401-47de-9022-3c55bc61e8cf@oldschoolsolutions.biz>
Date: Sat, 12 Dec 2026 18:11:36 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: typec: mux: ps883x: Clear the connection status
 after power-up
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:C83YiYtyQPHhBWwAfFK/OnbAlu9wPXslVC+vVjid80PKB9KxxtI
 Xau9OEmBmsl9x1alYd0jx0QojCe6iYOo/hsUHitD+AyrayAgw+4WKlxcA2jX52gFsRn/fzg
 A59+bXNwDGlytc3YZQF6+46phEU9LeUTB/NHKdLIilchU8BsEu3DEeqAqBFoJaqn9p72UK3
 +CRQE255mrE7JUeOsz/aA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:aRSb5xHJAxI=;0rWFuUIH67cB6U+pjCwMOsALaXb
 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

Hi Ramon,

On 12/12/26 10:14, Ram=C3=B3n Jes=C3=BAs Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
>
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.
>
> Write a disconnected state and wait 10 ms before the real configuration.
>
> sweatshopking reported the problem on the same machine and proposed a
> similar fix.
I tested this on a Snapdragon Dev Kit (X1E001DE, three parade,ps8830
retimers) on a 7.3.8-based kernel with a USB 3 flash drive (ORICO
EB05-32GB) cold-plugged in reversed orientation.

Without this patch, a cold boot with the drive plugged in reversed
either fell back to USB 2 on the host-mode ports or failed to enumerate
at all on the OTG port, and only worked at SuperSpeed after replugging.
With this patch applied, cold boots with the drive reversed enumerate
straight at 5000M SuperSpeed on both the OTG port (port1) and the rear
host-mode port (port2).

The patch sweatshopking did is also worth keeping, you probably need all t=
hree delays there. I post my version of it soon.

Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

with best regards

Jens
