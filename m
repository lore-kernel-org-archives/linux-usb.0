Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065482;
	b=OvybNI8lwgEFrWNW+fwQzJidfviDguRGqALx85CEF9Xz0sQj4pN4uPma3jw6wy03lQph
	 HiCAIU/aIMe3DNgzyw2MGUkObmvucQTzzP8qeAaNXeKo7whjR6HifP0U+5XmYsCJclb9e
	 RsGXDUp6dotJ1Gn/AE43A7xFx+v06fLtyIuVaFApHuo/kom8Kf1xwxaJ7tGl2BrPZ+P7r
	 yGox0VP2v3uBdccAO8aMdN4HGqBMXm/PA2GqghUVAsa/yX2FlhJQ8VgPMmng9vkmYxqoB
	 T2Cu5jhWqxJsvy15MVtMKOXBmDspjDKHB47hg1Ppf0GoDh6f3EYC3HoXa8TVW25y0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZfIcV40NY6AOBhbrSQbCEIyzQipHO4AWqXDUwP4Al9c=;
	b=k3zYgb1xarYnMQm8cJKWcWIbTPIRjAJLxUGs1VRjOv9iQn61N6yw8gMiVI5YC4q9Unul
	 OpW6ThRmx0PYtpwf0894QlEMTtRKZqP4LaJZKRYIfkTqvMJgeFA0WIriwN8CpGWYWl07I
	 3sXbSM9EZBM+kElzzxH8QAj5nclglzhJ2tKKD0LkcxE49jjazr40ppIqvM2MeZyH2xHRm
	 +aYjQRRZzHu2nfzhIamxk+B09HMszmp90OSbzU0amVHSyzm/2XLlnsAF65DgOXU00qR+H
	 /Y7eyJBCqpBryBZY6dqXMLN/zmXiL7oe/yOZfUmCthdACizu8tfxq2la9+5/Tcv6EWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXqBgumR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FDE606A32D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXqBgumR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70041F01562;
	Sat, 12 Dec 2026 08:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065481;
	bh=ZfIcV40NY6AOBhbrSQbCEIyzQipHO4AWqXDUwP4Al9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YXqBgumRdVYpTv5c0S8hL/fKqQNxeSMkBM7FqQz8TBlXZfMI3cgQ4tyvdWhGGeLIs
	 tOTagoEeLKH4GpkEp9Zz5QeCLJ17V4yKPMmtu9iGq+OECxUrmnzGg4xWbvVEtXAl21
	 z6dij8dHzXMPCcDuHPRoPOB2z+kD4LwVaSwFHMtlJeC2iCMhMd6T1Ypo+cozgyOKmv
	 H9lvuYx6vl1XWAstAExLu0Lifd6ssa3dlir6vhvZhenQA7VzVPyecI96Wap6PV+yCs
	 UBYwWQkTdbqlz2BZnH7a4z8h0YMmSPTNULugL1TkISveFuUIOWc6dN7YBrtwTGBt1H
	 UiyN9uHu6ROvg==
Message-ID: <sashiko-outbox-265244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] usbip: vhci: fix request lifetime races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212083057.24-1-shxzhaosr@163.com>
References: <20261212083057.24-1-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 08:51:21 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("usbip: vhci: fix use-after-free on early completion"): 1
  potential issue (1 Medium)
- Patch 3 ("usbip: vhci: give back unsent URBs locally on unlink"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212083057.24-1=
-shxzhaosr@163.com
