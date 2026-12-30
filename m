Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.242.233.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591332;
	b=HFTzr0Ed0ytlT7KtqItNY9nqpZNSEllIfYS3tfFPrRsHLvJeO7QDA+Z7AVsZ8FQzP4wQ
	 X8bJfsxBLqc2XCUqrRsWz64Xtr9Vvp9tysJ9xDGORmwsktMId8L+RFls7N+jQv+0r1r8W
	 Hy+Oq4RBjYuyUJKS48AN63q3QAb+CzS6u4xyUYRFlzXPvmpEDoZgKqFrXSkz9KW6wnKwE
	 U25GFRcspBAoTzeYW6/toCd4GWoqi7p8gapqH6jefHwx31rsGCz8meaB8VN9QaNaewfHF
	 tzWx3v1snuVozt6TeQt/oG0Rh4pgtdlhkepmVUw7XF8ZvP9ikIWCpYM0BRUIBvDltSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CLIENT-IP:X-CLIENT-HOSTNAME:
	 X-VADE-SPAMSTATE:X-VADE-SPAMCAUSE:X-DCC--Metrics:X-purgate-type:
	 X-purgate-Ad:X-purgate:X-purgate:X-purgate-size:X-purgate-ID;
	bh=9LVT6WGPKiAigMe/w6SngGl3c++5O3V7F+o4NIhrtUY=;
	b=MrJmNS5zp3dis5i9VA+DrWMhrnAPuvUFSsevGf9gYIl7AyVxeRizwSvV2zFp8ZHacT9U
	 VoxSAv/lrN/mT1u4lfIZ55z8KomRtou6wvWYu4Y8JDg5R+R8NNfPUBEUadQiBhtdEuY+W
	 FGIyV3iUikgORVOH7cQgnZnjGMC8hWfPJbFZJqo8VSJO9fDU0SepRHa3WhLcBhVYkYjIJ
	 9vf5ypKdQ9aIgGtdXoUdO4OntmA13/BG1o+inBxQF3w0Hn7sh2CAxoIK+AUTCzUoB9zfy
	 HkFY00s5CATKQvznXvq2dLu6WG6iMLehOHAxjwviWSK15qLuFeZiUIj7AY7ZIyuQSyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vanilla.pl;
	spf=pass smtp.mailfrom=vanilla.pl;
	dkim=pass header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=RVcoABuI;
	arc=none smtp.remote-ip=46.242.233.76
Received: from cloudserver3328023-3328054.online.pro (cloudserver3328023-3328054.online.pro [46.242.233.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9230606A683;
	Wed, 30 Dec 2026 00:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9230606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vanilla.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=RVcoABuI
Received: from op-sv042.home.net.pl (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.mx (Postfix) with ESMTPS id 78C10260B19;
	Wed, 30 Dec 2026 01:42:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=vanilla.pl; s=dkim;
	t=1798591323; bh=9LVT6WGPKiAigMe/w6SngGl3c++5O3V7F+o4NIhrtUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RVcoABuILLj8OZnhpbxkj6DukLCXIRFhf2wf+sEjLSnlu06r7Euhtte0IMFfzX9C4
	 UMU4buULU+eio0jTXG2Yf9/OMeeCuh8dOmzXPvwnshCVY0m1WUbB/yv4Z4cGWaP78r
	 dXfjJxsP4q2j9kgbAmUmto/XeQY5FOjM2etE6aGVVdZNvPOzI3IdpLc4xUtW01vwKP
	 6uZguua6MecSEzF0WJC2YoO5mZ5LgnwKvzIHGXYQoyn+f24p/fLO7YEu6RPSEG/ja8
	 QUBzNTsb9ox8cctx94DMIg1+0uprVaQaOKcNqyZTDX1M2UdoJ18+hiull/tF20TsJe
	 8BusrkLGWbomA==
Received: from pandora.vanilla.pl (77-236-26-111.static.play.pl [77.236.26.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by cloudserver3328023-3328054.online.pro (Postfix) with ESMTPSA id 6D585260B16;
	Wed, 30 Dec 2026 01:42:02 +0100 (CET)
From: Marek Figielski <marek@vanilla.pl>
To: Jakub Kicinski <kuba@kernel.org>
Cc: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] net: usb: qmi_wwan: add ASKEY WWHC050 with Qualcomm ID
Date: Wed, 30 Dec 2026 01:41:54 +0100
Message-ID: <20261230004154.3266430-1-marek@vanilla.pl>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229230518.2448952-2-kuba@kernel.org>
References: <20261229230518.2448952-2-kuba@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CLIENT-IP: 77.236.26.111
X-CLIENT-HOSTNAME: 77-236-26-111.static.play.pl
X-VADE-SPAMSTATE: clean
X-VADE-SPAMCAUSE: dmFkZTESsf4GVUJklp8v1+e4qix+J6ttJb618QxHSlmc8EPimFnYMX6rKjnRwwq6a2kMVXfScyCRTfEGm8WgKUzTFdW++lH7qkAQ6XLO0Fcph2Ci550RnfLY8Zq/mb4yk/w77c22h6nlyLXUHWtKOsRPXHMqmnhAPRVySKSj8iP/dR0KEf+Uyfq9AfGbGfgTj53qcrlLT7S5cy6PwvCGmsa19ynrWwyeQcohB9xcUYEr9I4ZmZGUzACV6l0GGXSgMBCnVYn+OvSeN4WWZzSzcyGLSUexX/lJCYGU7ZPTEEWGw+/HNgvOhJ+p1CjoR5ypL4WyqPpGM8RTeKzSgBv7jZzIapyLktB0izSKGaH1JzzgYtP0a4EcOSZQn5vE0g60ZxCf0V6gloWYUHOcbjxtbqlNxmoiK9cakJ7SWRzYM20ivh8eQ0QYzQq/Sq1dQckoy8onOZ6xuIP7tFPsffcfdVkN8oDm0SwdFcGga38HXYj9BXrpI23cgEfn050Ucr/lkclGl2jjaLM6IIEOltiWFXdFX9gb8sMXWSRPvxUNGaM6r9xwXClyZNFQ7bv7mtNHl6gEqACQw3l3F3S2JIhhMlXGNDqzM1LR7vc0JxwU8eI9XoCxFCIYJyj7N538vYLGLf9HRCN7hkr8LwZp321yb/zTlB3tpjB0ggPOuly+rVLX7snxTg
X-DCC--Metrics: op-sv042.home.net.pl 1024; Body=8 Fuz1=8 Fuz2=8
X-purgate-type: clean
X-purgate-Ad: Categorized by eleven eXpurgate (R) https://www.eleven.de
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-purgate-size: 592
X-purgate-ID: 152494::1798591323-F12AF235-0A9C1CCB/0/0

On Tue, 29 Dec 2026 15:05:19 -0800 Jakub Kicinski wrote:
> Was the failure without DTR seen on an older kernel without the bcdUSB
> check, or did it have a different cause?

Agreed, the quirk is a no-op here: the module reports bcdUSB 2.10, so
qmi_wwan_bind() sets DTR anyway. The failure was seen on 6.12, which
has the same check, so the DTR explanation in the commit message was
wrong.

> Would QMI_FIXED_INTF() be the better fit here, so both entries for this
> module are handled the same way?

Yes. I'll send a v2 with QMI_FIXED_INTF() and without that paragraph.

Marek
