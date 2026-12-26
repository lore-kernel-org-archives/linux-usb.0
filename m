Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293498;
	b=5FOhNTySo/bTBLN5OK9C1vS0LXQtmSlvu75MJdVzqUnRlLtKKISkWmFpwgCehiUhbKsv
	 NAy3LmrpXBrcP8tLFkVr1p4V1a1teCA4AMJW71E+dY6ZLg6zErLqjiwYm1/JQdzelJwm6
	 OpF//A/on2U18cx0Ru4gHzt/Y9RCx3557Lym+WoT9ZDR0uTA44fyOne5kT8/aDV0azdGh
	 X+2JAlbLLiyAmHt0/00I91JYe5+138243wF99AjbYFl0UrY+eFsvJoZ5nezmIm2VjIeC6
	 7ZvUC0t5I6RoSEpcagmHMLpM/zmwN8tII7BfY56V5fgMV4gFqiOKAQCeiQmi/nmuTBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MOVyfqvhgCSxyOFg7a7xvCuFy6nw3lhwkHofFIG2kEw=;
	b=y6VaD9fw2bXVRxAGrs/neD1EKFYkXwDCtKqwTPc5i0PsH1SSAvoCtmaMzaxukp6JDjL2
	 CKXljtvw6YMYQ0dZcBu0PXRKF0kNKzuobstHMyh7IZ3slZ83caBUJOtrodJSM0V/THZFv
	 X8/tJweGHElgb9w/WhU0Y0tgHcvRRe13M1gRateLSXzuCzzTVXIVp6LnSNuvqAsq9qHHo
	 K7AcE31pjhtIX7sJZaKE5PmjkCvAvqeGcWc40T01ADqJjQjEN4g4WUPdGwTph8rUPVVKv
	 b9IBSuD4nOajSnmhNy+SFJurxZVxyetmD/htbV8norWPylvpHDPfe4ObxO4tuXfmQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8Ra+u6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F31606A31A;
	Sat, 26 Dec 2026 13:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8Ra+u6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F991F000D9;
	Sat, 26 Dec 2026 13:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293497;
	bh=MOVyfqvhgCSxyOFg7a7xvCuFy6nw3lhwkHofFIG2kEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k8Ra+u6YgldO0HHTZ6iqNPjQcEinUt6iTBekM7up3VEgXP3bkcdw2Yn3me3W7mfTo
	 D3XW3Lt5+oE1DkHfOuAYUxB6tTwUlwK+6MTaEpjUg9zEut8i7SsTltTLYZXH5iZPiw
	 XufcDIayc77Qwo6BOaD0Rj6d3m3Hf397kDS1baC0X1kP/MG3DxYnHvwWmPgjHzG/u1
	 DciQB4hWUDAhhp4O3ILe+C5CavojUpKYeH22koRcqll0jPsxvHK7Qfwkgqx6x0o2r2
	 xZ08m6InwXKj4n2kuuhLGjItjmV1dBA7wTatwneya5WdbVC1qIgLmdo0JyATK8tf9F
	 zji/UJR9CIj1g==
Message-ID: <sashiko-outbox-288998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/35] usb: typec: ucsi: thunderbolt: acknowledge a
 mode entered by the PPM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-20-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-20-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:58:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: typec: ucsi: missing Fixes trailer for da87d45b1951
--

commit 05a997acd4afa9cd6b02fb69aab809498c746c1d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> usb: typec: ucsi: thunderbolt: acknowledge a mode entered by the PPM
>
> If the PPM has already entered Thunderbolt mode, the Enter request from
> the alternate mode driver returns without a response. The driver then
> never sees the Enter Mode ACK, so it never configures the mux and the
> retimer for the Thunderbolt connection.
>
> The mode being entered is the requested one, so acknowledge it.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This fixes a bug in Thunderbolt alternate mode entry where
ucsi_thunderbolt_enter() returned 0 without acknowledging the mode.
Should this include:

  Fixes: da87d45b1951 ("usb: typec: ucsi: Add Thunderbolt alternate mode su=
pport")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D20
