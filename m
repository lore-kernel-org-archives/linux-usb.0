Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398113;
	b=GiGrmVj3/4i2YoG+f3Bve54mbpdsK6lEUaDJFZS92BP7N9u5+jtD0puMAmjsigjNFvxo
	 nHnX1H+2g/7owsxB/sXn/7bsKTY2gA9u3P3s+sSHyaEW4lrNss6rzVhsjA8L/+N3dFyts
	 SA9tpwRuTrjjzf7/yJSCqWzYL4pywoqtAOLb5dePrwGGDYkk2rBmvxL961ogG8ymLItcA
	 c+LlzR9Q9fAgbNy/tYj2XeeS4yCiLybtDFgpKxf5pjIgxEX529xvU/RycmKOdlf1CRFIP
	 RvNkGC04bUwEkPixPfPL/YzttTu42/CsRnmi9y1Y9JN2lR7Y5c/lZ7R1FscErGqdEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398113;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9mvo/EWuw+b/HgvT6Utr1k+EyIDtYOx/UQD2JNT1LsE=;
	b=KB/QVXg2YaSRAdDnA+rUwxvi1vrX0GnPIx028bDYj0RcuNQRxd0ptbnUY7JY+DQts4Kn
	 WNx9TWP7IWnj+107ZzJPGG32QBeoh4ssCcAHMfYqLnT8qXKZ/rhfL5TlXk8fZjv/Jc/2Y
	 rlAiM/MkKw0MGSyRY5Dw86l5LVVOkTbyzL7RbxDloG3OyWyT6WsnQ07I7YoEa/ARG1MSN
	 nWyBhh3ZK6kzwghfyNCVSnEuU7hfJd3fV5ZFuuwNP6FiIpsgx22kIktb95HwR68MpLo3x
	 s+l0rfnDFDFTUuKePvzHQAMaNSk2EnrmIGq157Qov6ba8cli3GYXWIKIFEC1bb26KTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=IQ2LCkJh;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=JLy+SN5u;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01D7606A31D;
	Wed, 16 Dec 2026 05:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=IQ2LCkJh;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=JLy+SN5u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398104;
	bh=+UP44jkTyaoo2/KWqyt+IUuCqqSeCnQRvlktd5QWAXk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IQ2LCkJhuZZk2Xrupp6X704wiJro5LUStHcMeRjwOt7PwZdpCvsyXPQ+Jf2k+VtKe
	 cmPWCoRXonXF4SJ76qAFWIMekq6uir1Q2TU7IhfwyFQS8gA4RdZ4MSfWXFWZH39aka
	 eb3dWZww4hBJzn39ogvJHSfQZ83vgAk9NZdKAwEQCqDmgXBft7M2wuMxajmc4/qNpx
	 Alx63OnCear//cX8J9TKpD68DBBWPeoUmq1rxcwmVObVyhjsJJTTye/UaC7LFEXP8C
	 6hFepVKExLy5t57ih00uw+hAoXfCuUrtn+jXijGhA9KQws6RebR7jC8/0oKmaiAf5j
	 UnKRIJgP8a6SA==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id D35F14A1A9; Wed, 16 Dec 2026 05:15:04 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398102;
	bh=+UP44jkTyaoo2/KWqyt+IUuCqqSeCnQRvlktd5QWAXk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=JLy+SN5u5lHgT7e6Gs9JRPCdFgC5L6JanoPhpNmpcKY348+o5PNfFriqeiDpqSE/g
	 YvzPyxK7xJh3G0U7/6qQW1fjzFpXueJjQ4Kj12RGsEXljhmOGn15mqP2Aojb/FjYmP
	 7t7zzva6F1Lrao18ydU4ksYGJ9WSr/SdMMQK2wmKQT2lYlOuONkA7eZTX2+rgMzRJM
	 0adJdLBeoduL/kBGH0eoHesj0C+Ue1ya0XXD7l0Pee7cxn8hkAemTRciRoV3e8+D/0
	 11X/c0m7HCowhuNVBBOnY3oHLThjdFVCj5SrApYzIjzj8MNR/5rdY3FxXPEQniG3+o
	 oJz7a3z/AMqlw==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id A203E4A194;
	Wed, 16 Dec 2026 05:15:02 +0000 (UTC)
Message-ID: <bc1ba8d2-d7b8-4769-a7b3-88cae3e6a335@birger-koblitz.de>
Date: Wed, 16 Dec 2026 06:14:51 +0100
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
Subject: Re: [PATCH net-next v6 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
To: Willem de Bruijn <willemb@google.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 Benjamin Larsson <benjamin.larsson@genexis.eu>
References: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
 <willemb.12089b7e97c83@google.com>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <willemb.12089b7e97c83@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks for looking into this!

On 16/12/2026 2:54 am, Willem de Bruijn wrote:
>>
> 
> Please address or rebut the unanswered Sashiko findings in v7, in
> particular the High-severity autosuspend deadlock from cancel_work_sync()
> in ax88179_suspend() (patch 2/2)
> I believe to have fixed the issue and will answer the Sashiko findings 
in v7.

Birger
