Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002531;
	b=PUsc4+bZZxZXfZCGKhZ+VPAXV6d6/k41Ay4j1cuvspzaraR9lAhuznJc+wSbchamjLQV
	 pikyE1djSMXxUYeveSWuFlsCuVBA8+mR2x569Tffh0pZmHxSfVDfHgYhfWsOpoDCBb6nX
	 lM7UVV0/LpIfmslBv4pLdv1Zy+DSpmvNxr8ix76m4PSa7dt/mlUwliNpOGkrKqASNV8T5
	 Ig95p/Sp3lViBx6pXMxi6k7JnT521daMVsUVUfaoQN1Fq2SHHBVMfuCZNHUTqt3l8yFns
	 +fYF/C2MwuDJEiVD5rXfBr9f7qw99YY4kfHO5rHWlLaXzYSyXYVInXqtaTeyEu+V0yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Wir/gqaNeAe7Gyq5hX+eiXgSj3BQ/WX7kZxyh7U8TT0=;
	b=FvZ1Q/2f56yhMchwI7u0d/zDzwA3I8dReITEWw3Wekmc0kWznGbiKAzPg3Jt9FImFqDY
	 zjvb29KUqRQeHwwpEnKs1GgT7Lst7lgDJiRriLYDa+zlmyA+DYu/1ohFaTixaAryNIMgD
	 bWb9zhIqZ0NKuM6+yEwjuN92ka5v+usC1VBeAckjvXaL18hHX0j1bHcSoMhOnoABEs/k2
	 AB0JBPOMRU0vXoD2WmjoZiplk7ZzcwJmHl/T9JkHgotDe3YRNbemZHZzJtBrzRO0Ertnl
	 dsOe68q4nMujGf6DnYqReEl+FYA/egnVOusqI7jdFRj824rvBNnKcorI5imPRHCfAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW05ss4n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F87606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 01:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW05ss4n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E925B1F000C1;
	Mon, 30 Nov 2026 01:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796002531;
	bh=Wir/gqaNeAe7Gyq5hX+eiXgSj3BQ/WX7kZxyh7U8TT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XW05ss4nHS6GYeTPOxMcapMibXIbAsVNNptNwMYg8a6HfBcpj3081XDOQXjDFKjGS
	 aNMvi7PQnU6ePwxqNTDNB4G0XjI/6ShVrHFpe4/GePI/MyKdjxJdOTvwebfV3RuZWk
	 Pg68teFyTJ00NtCW2doDkx9uSd6vPM1g+BSvWjdODZ+5JACMihic+XWe6La9FoqwHz
	 9Wh6HQf6lcZhjX7o/N5pIsVMTG5XBIeoWbYa/Xggh5df5j+gWg7mw/qTza773H4f9+
	 Se1YnQkeh229eFzgSzW8DdP3+4iIpuHujiQY4rBDYRG5zPfLMayX/RpPXJWTbr7EeC
	 5U08edM9BOA0w==
Message-ID: <sashiko-outbox-240210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 0/3] usb: dwc3: support two connectors sharing one
 HS data bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 01:35:30 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012603.1894=
58-1-xiaqinghuan@mail.ustc.edu.cn
