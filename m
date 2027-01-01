Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832664;
	b=bZzkzqFfW3Jk0hY8qGixcrpMiLl5ZT+fAv4dfqzottiFVp38BBaCaveHTciDH0+X35WW
	 aLi10DOuRavaJItdm1TEO1a5Yly9oUraFXL9H2exo4xzLMk7U9c+heRwd9Zz6nxiZy6ev
	 PycQ1eo4Go+Ozl9AI3IfQJI58pcnrhChVGkO0uMHzXdvG+NAKDilRIN0qCmHTdLVBossf
	 0vwy6+mE1QlPaoNuPW8Z/KpmkGTZFnicix8hV4HZDxtlnSjLc0+MjW5zr8+kZj3j7OVds
	 qsxjesDjCBaAAtcuj0OIrxSasrX+k4ZlqWIx5v2CoQpqmhrSu0xAlrEDzlf+pmq96fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PzFG138nvJODz7KE/hBTyhDZJCbhNhDwQ5Kupry3BMg=;
	b=eBsPv5HacMVXPFvFScMAU9FEHfbvRtlCVNeHF5HRtB3tOqBuzh+SahKNZAesJTFgwH+w
	 G2RxiFQkUMGoapa9jCyNuMfMX5SXuhpP/+8TfRaPkH9/lwe9xlVviP1DK/WGf/ZQlACpm
	 rcWDGqpgjye5LAE9hZZUC1fB7SH2AOq8uct3YmCP5i9XPmL0NVpmxApzAdpfPlTnIc5i0
	 ynp2yD1+IOvgV1iDHTZARybwQ+95P7NUsGi8apqqSMwrBISPvNY+FUkZJo7g5gg1j4efa
	 QXSBX3wjJ0XmvU9/GLIbBOt7jNEat8SbIZQYjnjr4appB5b9A/PIzYPR688y01eX0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FyONeo/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E04F606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 19:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyONeo/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C221F000CA;
	Fri,  1 Jan 2027 19:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832663;
	bh=PzFG138nvJODz7KE/hBTyhDZJCbhNhDwQ5Kupry3BMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FyONeo/RctB3lkI+e9q36Fvp6FzSaOOH1/dw6kMUQ9obtUgWC4detk86MmQ9KG2kK
	 F8yrF+DclNtAhoNvxdDzA9lmpW62Pme38Z/c+wt4uS+4civdEKx/d3ITLzuDiXrsLy
	 +6Nx3OnBqvJOZ0j6mjYOJFOC2A7LOM8izrrey5BOY9CpNxHVLPB7UiTuvwMEHYtCmJ
	 MpqaB/akNSv5bwe9bnPT65zOwXuRLqdR7OXyqxEpmcRMlQ3+/hA633p202PZ0CKKnn
	 GZLteVg998r+MKg3JAEyAm+U99jPv4sfUyzTpBYxygK1f5sbivQF7tvtMAMTKbKmTZ
	 TP3YfZXY4dYWw==
Message-ID: <sashiko-outbox-294982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: acpi: Add UCSI 1.0 quirk for HP OMEN
 15-en1xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SXNtYcOvbCBCYWhsb3Vs?= <i.bahloul01@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179883140792.68783.15858321292083105111@gmail.com>
References: <179883140792.68783.15858321292083105111@gmail.com>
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
Date: Fri, 01 Jan 2027 19:44:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: typec: ucsi: acpi: Fixes trailer cites wrong commit
  c1b0bc2dabfa
--

commit d73e78dcdc5d7300eca1c135067fb1bfb6058630
Author: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

> usb: typec: ucsi: acpi: Add UCSI 1.0 quirk for HP OMEN 15-en1xxx
>
> The USB-C port on my HP OMEN 15 (board 88D2) never shows up in Linux. The
> EC reports UCSI 1.0, but the ACPI code never copies the version to the OS
> mailbox, so the driver reads 0 and bails out.
>
> Same problem as the HP ZBook 8 G2i 14 (8ED9), so reuse its quirk.
>
> Tested on BIOS F.30 with a 7.4 kernel and a phone: the port shows up, PD
> works, and it survives replug and S3 suspend.
>
> Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Isma=C3=AFl Bahloul <ismail@ismailbahloul.com>

[Severity: Low]
Should the Fixes tag point to 8243edf44152 ("usb: typec: ucsi: Add ACPI
driver") instead, or be omitted in favor of Cc: stable@vger.kernel.org?

Commit c1b0bc2dabfa ("usb: typec: Add support for UCSI interface") only add=
ed
the UCSI core library, not drivers/usb/typec/ucsi/ucsi_acpi.c or the
zero-version check.  Keeping it can mislead automated stable tracking into
matching a commit where ucsi_acpi.c did not exist yet.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179883140792.68783.=
15858321292083105111@gmail.com?part=3D1
