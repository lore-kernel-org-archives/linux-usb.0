Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007285;
	b=MuGatiEMNooz3Jz8qfu+/CFl0jB61R+ldQCfYthl9/nE76ScvWiJxP/LTQm8i4CX13wE
	 EBq6pYz9aqvbfICRKTuKtZYKGURIA0zx/PgZO7SfJES7iOOcFU4RQH7vngCeTclTcAO3u
	 qyHzpRRzF4rxU6W1o32HH5iXedcSmtiMnitX9T6A5UIzworNwDMCYwMHtWD4fKkQvcLA6
	 NGF/khNBpygc0G0wpu4Zoq+WqGbCwJkMOPDK9qu4bhezy9iqDhDc8CQXJPGUsLJOnPHlw
	 ThALhOenq32xitQYPWNkUDT2AioDGxzlGUeKLQzLe0N73Ot0DgkNOGI/lHgIoJG0xTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5SSIifEPfmqm25lg0RbvFwDfJFLJZBAZB4qd8m5dPeE=;
	b=pLZR2ch5BiTkIAVZaSi50mzHR3/lf+3aVIdJqdzORyBiBVFKI0sOBc88rq3u2gULiyj5
	 26KksBNMuibuME/IZ06f2Q1Xe11cZlfwO7nXCku3jAk0W5IQnHpJvGQIlRUM/4SWLORiR
	 G4pAs+j20z9tRjUq3it64N8cUnktzCqLs9gvxSw7FVmz6V4SIjm+uIg+EE3hbyvCtL17F
	 IzbiscTFrQeH9f0R7t1Q/KyjeiKPCCpLpsG6QLbAzvjMa3IANFCL+7GDHQH4K/iaaiz6l
	 jteL5bu/Ri0dnFuSYNb5o6U4WPeJWl3oSId+c++LyiKR2fMGSEPg5jLONn+lMn+q09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOYcj0We;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39126606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOYcj0We
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0DAE1F01563;
	Fri, 11 Dec 2026 16:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007284;
	bh=5SSIifEPfmqm25lg0RbvFwDfJFLJZBAZB4qd8m5dPeE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kOYcj0We1/gonomXEH289b3OFDzzyJI5Tlk6keoY4x0+HpskHMAp7CJZNvvEUjfcn
	 HRRcmUzQ3CbLR21tv445epbjhuoLEwhtFuFYtxoOXySZfy8YTB59IfSoQaH4km2K9J
	 UHc8CSVeVhXGpBf517sJZy1dTMCnFY09jEGaQCbNVrTi6MloMoqY0n+OXsuToSan0U
	 EJBgi2PfekY8BVE8Wze8nf5Cx5IK92yIglGJie7wdciV6J6jUWIeQ5ojRYkQv+W+Nr
	 RkFldCjGl3y0CQAJqUjx5MO9tU+QqSMnoEkIKEgCsjkWok22t+NVNHpL1BzsBq4yTl
	 ynJEkIBfok1jQ==
Message-ID: <sashiko-outbox-263989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] soc: qcom: pmic_glink: Report wakeup events on
 behalf of clients
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211161608.1773-6-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-6-tvlad744@gmail.com>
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
Date: Fri, 11 Dec 2026 16:41:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: qcom: pmic_glink: directly includes linux/pm_wakeup.h
--

commit 3986af48c742c54f6ab27d80f3dd0c8d79e67005
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

soc: qcom: pmic_glink: Report wakeup events on behalf of clients

This commit adds wakeup source handling and an optional client wakeup filter
to pmic_glink so notifications for wakeup-capable clients can wake the syst=
em
and keep it awake until delivered.

> diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
> index 805c4ee85bbaf..a25d7967629d5 100644
> --- a/drivers/soc/qcom/pmic_glink.c
> +++ b/drivers/soc/qcom/pmic_glink.c
> @@ -9,12 +9,14 @@
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_wakeup.h>

[Severity: Low]
Should this include linux/device.h instead of linux/pm_wakeup.h directly?

include/linux/pm_wakeup.h guards against direct inclusion with an #error
directive and expects callers to get it via linux/device.h.  This currently
compiles only because earlier headers pull in linux/device.h transitively,
so changing include order or transitive headers would break the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161608.1773=
-1-tvlad744@gmail.com?part=3D5
