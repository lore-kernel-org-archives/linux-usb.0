Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367501;
	b=2Opv0tft2dzdplUz4vZghs6InNoGdsMF87iGqLt8iiqzcqxZGenDe1jnDZb5ifVLUWid
	 TlVL+kUA0kVZZkxHoXylTGrDLNZQgUX8P1oBGVrVjQeGnSp5YvgJBS6OsDKRN1sr1h8xt
	 gELGnnO1jjkbCfaqroEOGGz4CjsuofXn0lPss3xShXuaTdXWGwN23722Ozwi9/i04P7cM
	 gUHGnLbUDJ5GSSM/Ae5lAMJZKwOc9u5qqcLIXvnqZAurl7ogdWJ2jDIlSyzHDNGWtwAAF
	 ZkeWH9lwwCDNQQnvI09cWtWaKe9DkTl/3X/lsty9V/KBjdHd0sneuegN9aW2Xhdqwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gPzYpqRjfKEQC/t4sPUecyv7vfqLUmpOe8HkZvwFfqo=;
	b=Fbkw2ZQvz1B6Sz2Uz6EM2GxV2KJ+4xe8SnR3VGzKdCW3IUxL1s/+zF1ivBtWMyN8SL71
	 CTnW2eV9lGKOygdjFcG5NJNUm7/dXmyO+DvUWx5KTeHCmPWdMqeX5feJEwPAzzbQy1mrr
	 bLZjMumNcjWL4vFJc82BW8Y3+UF8he2mibSGKncmf+uW9PWq7O/rhjnIrbAYT4hZPyDzF
	 35laT/K2QbG4OtUvIP+/dwJMSHQQQWTfixcfwpbqST+CRgUEb76l0C6IC2VT9iAL04UHl
	 UaugTzgkfcEMgQLzuYSZ/dwxESi1TjLDBKUBmjkoewfwL8fFZyY2tczLPbPQWV/oKCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWbtOErz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19EE606A32C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 06:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWbtOErz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ECAD1F00897;
	Fri,  4 Dec 2026 06:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367501;
	bh=gPzYpqRjfKEQC/t4sPUecyv7vfqLUmpOe8HkZvwFfqo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWbtOErzOasR19qmVucljekkg8j3DkVEZ5tRn41sNpkzscMAPgKii8cyt04nuU2Az
	 hpuu2CKHe5daWVB1nyu+55He0q3IrZZ5z6/2t1LzTHo+IfccDhr9X75QzaEJMmctA8
	 rrmxojvMUnR5K9lcAZToZ9A3Z4qgdrsP9Q97o8vXYoXAIqwW6SkDTJVWn2HVeXeJ/d
	 9MJ2om3XX8gjcF38AwkTVP7erpN+9n4m10rJW9oTUUTZwkzdwj/McYhkdNhzvLMDf0
	 HCMulBqBv5tRRolKktpb3iajcHYh98bCvU2eACmdFEJuw0spYnpwEQL4GsEp9a9jyA
	 kkiSuMMeP4j8A==
Message-ID: <sashiko-outbox-249269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] usb: typec: ucsi: Add IT527x/IT885x series
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amber Kao" <ite_pd@ite.com.tw>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:58:21 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("dt-bindings: usb: ite,it8851: Add Amber Kao as maint..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ucsi-itepd=
-it527x-v4-0-0aa4ee23c790@ite.com.tw
