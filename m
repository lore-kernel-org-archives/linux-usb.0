Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247295;
	b=VnTYujUyJUA27gG5BJCKK/g3trLWyj331QFsc2qHUdHB/mS9q6wicxmc/gEvjSeZz2IZ
	 S+QX3drCU9OclQjOLq2Xl1YNK/m4jytnjFlxHCB1bQK4CgsnfxTSejUTm6R6y3zczKiqz
	 WXsMnWDvsM9+JSADZx5tRMznoIUOVa6wJmPTsO/dhGssKHdVRNbs/DFOxcQSXff/q+0rm
	 1hsxAnIiHhDhcYaOVXTHsAqa84X0HwaMkv0T/7mMjFZjmmIW3dN9OE2e2bVUqgIklZlVI
	 KQlzya/wvpbAyOwD28YNM9tOgwaNubljSyEzy5XkvVICpt0mZH7/UY5N3zNKNdAYXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q0Em3/L3l0AorKcwzp0cLChnE1GvkicWdkb0Eg0BQdk=;
	b=EDMYxjXUGm8LLwXk12v4IpYTwujc/1KBJYzjc/TwnGNcxieCwLMHJiUvQpAs8Zjxgl4u
	 6vUA6fSF5Y2TADtOibSizPOVj4SyNfDy0IpnB553f+sPv9gRFnWKo2nkfcl54uEEEcQJ3
	 rKZjC3PBQMdj2iCFGVjbhGjy0n4XT2Mo0ZD5R5VbRBF7RfFAeHpFt45LI6E32TnPa7jCP
	 ne1dBR96iGzZV8D0VFG7YBziLylI4Ld/7DfFuhSZfxT96IEAOi9nUm0KxowkJT1ed6c3a
	 zFVVlDRKVJAb2CzlYYKJRNt2ii7NgfCnMszUALltKeZHxXwJUP19hGfmuAUd07dlO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9Zr1kd2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856AC606A6A8
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9Zr1kd2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE37E1F01566;
	Mon, 14 Dec 2026 11:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247294;
	bh=q0Em3/L3l0AorKcwzp0cLChnE1GvkicWdkb0Eg0BQdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U9Zr1kd2B+VtpUxbfg+KiPR6jmhxUhEuD2P86Z2caGS6lQSqHnpQAEaZwG7Kdiyhf
	 D7Y/ZuhsTZikKtSzjGQA9f4CPtXoMAqaORQF7LXNDFnlzqR15KtcpMh5EaKURj/29l
	 kBosQ6u6m3e8h+R4w7jmKITCN33qXI4Zu95MJfND+7BeZOUFDQsA2q69rKUpicWHES
	 2kOqy/oU3H93wL6zXdV4sfWZy2adsbIRE/i90Lo1EPWoPVsi2Z4NyYo7HZ0ehehHNo
	 byGURpmz6pLljuhROsMpr8cAs0fxr8E9OTDp4PbqkI7+8tzqXklWeAHphrQZKSmArN
	 vFxrNx5zwUyLg==
Message-ID: <sashiko-outbox-268426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] usb: dwc3: cascade USB role to role-aware PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com>
References: <20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com>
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
Date: Mon, 14 Dec 2026 11:21:34 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-dwc3-phy-s=
et-mode-ext-v2-v4-0-880608743dac@foss.st.com
