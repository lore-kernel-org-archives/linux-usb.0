Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075680;
	b=G/5MmJf2WkiDfJo4si2xBwNydH9kkL/aLm8IDNetJ0NbPV4eSvK/WHZkevhvxuMxUhVx
	 RG0v6TU2PY6ODFBjXKm8qdYjsNM0MoPzYv6bZEIa30eP2QrSUSOLA7x4uY7JLIEjnUwoe
	 BpBPar4LK226HNh1RxqbHLwAfQH7Mtt9rlQ0pBW/LoFTpNUVJ2U4vm/T0tWR3Y7nWfMsP
	 U08fXrEv8ldIrwF1tN5M1/olliskg2kcS0ARrFVEqiguCRVZk6j+ck8mOHfVbTjJ+GJcx
	 D7W6dor7eF++I0WvPE1YqRrNFrSh/LWpmZXQ8tX284aiwAyeXlthi2YkQWTN9T+1pGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wBB3HcHs/bgj4mqpKFrvJhloohccXx611UCZHwzEGuE=;
	b=bHOsoHtZ02nRda32ByDNhE4sXPIhUIgifp/tBSm2GEI5PW1Qw2JykbUnQrv7ActmlyZ4
	 wGyCzJ3ZChi7Ok6y8zkOKlPrDN2PXFbgxg9apFOm7jdV6iZE00Izn3+pHen+1F4P5qGfr
	 HL0iwdv07EtV6v1L6nerpe0wmVAZBCd7kDCtC2k49NKE8SXh8XNE2DftD7cfXtqEtM0Mw
	 A+ttOW6FkOCZZnRVfv57VWmasW+o+s5/WkVL9zy/3LQuIvKZRE+F820cbBVka9oavSiZ6
	 mo2jT1TNo9idX1pBMbDbhtM36PKMa+cz3b14rKPA/vshmXL/l90usg+0lYgl4pGIcQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiMQpTlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFBB606A32C
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiMQpTlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41AB51F00936;
	Sat, 12 Dec 2026 11:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075680;
	bh=wBB3HcHs/bgj4mqpKFrvJhloohccXx611UCZHwzEGuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BiMQpTljpB3yu00S+OgYC9bbzhRZli1uCc5Hguy+fHa5gB0Eg6yvJaRrLc5wg9OeO
	 16Zl2cjuERZVK2kEJc5SbQfCnR3mWP2njhLHToeP3E1xpZt2sJt5/GiwGyAMAFJfSP
	 fmhglAXEssDRHg1XJQCLVq5cptyklIzjjs49pg5I8VoGPB7+vpcIhV9ZnS7wBH0CEY
	 2bG0iAVO/9kMrZyyJEPFOpOVX/1P5eGiKwovjW9RUyg3ISC87rMs/Uc2xZfTmBS3z5
	 R304fSm33fXjg1jqN4TXpuznhUQiKv7W6IjojEeH+oYJpvoz13t/7C0+/cHHPD2DKU
	 fXEdP0gyJlhnQ==
Message-ID: <sashiko-outbox-265490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset
 recovery, support wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=utf-8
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
Date: Sat, 12 Dec 2026 11:41:19 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: typec: qcom-pmic-typec: pdphy: reset the PHY fo..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 4 ("usb: typec: qcom-pmic-typec: support wakeup on attac..."): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796989190.gi=
t.vladislav.poplavskiy2004@gmail.com
