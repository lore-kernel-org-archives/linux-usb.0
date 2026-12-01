Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137480;
	b=smsOC0Ny4ElXHJLI5jbczqn/410MX6vQZXbe6IN7qVSRRJ0AhfMcQJCrLCmth1hF3GZf
	 DVb9smWA3eJ2u/5CokMBsN3MXypRLv0+yvbLY0dcT4njAKB4eJ17u6ctr/GI1vL5Z7qhP
	 Rgc4delkJMq/P1nJBQikgQ20d5SS2gGg41YRwUEq4BlpPGsHjyG8/7FIa7B1CUglnKSv2
	 gWwOoIlZplO+DrdXvFsvGbu7/T5A0AUnQXJygenhp3QupFfuRo1hDgpqUcLEHVm/N4dV1
	 7UAD4HOoBIyi/+Dd0oxKal3RhyM7sf2xIJ5YcczB3gShE0Ts1ZQ51UKPDnXxay5+3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8gDciwBfVRoNIZKR46xe50oxbIDo7I/CAstS8aczYp0=;
	b=iXibuwOvUhj9oFcJ4IXjitaF3+8FNkRM8FQzQj89HiAf1WwafEVFEf3OlghsF63xaON4
	 NorjHWduyroQqTpxy7ICqrNBlwxFXfFx0RwntLxx6jztRYAamqHYA4dhSe0k761g7Ivv5
	 25YcJYlRqTBQbx8wTExMxqRkL47uouP0XuYiBswuejbHiqQsEBCiaS6/6/qCQ9mkyA5qb
	 1pmtARPPP63lewkCikySg1YTwD3fOl2jWGNDOi0qTjCk+f2uYqm5Oi+2DU/kK5IO0QQBW
	 OZ2H+ApL8cxNq9TXSzx1WdajRsBgPGGDIbqvC/5pk249ulGoyRz5AiAP0nBj7qIApZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aro7YKLO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8D4606A32E
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 15:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aro7YKLO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862671F000C1;
	Tue,  1 Dec 2026 15:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137480;
	bh=8gDciwBfVRoNIZKR46xe50oxbIDo7I/CAstS8aczYp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aro7YKLOIvfzG4k4RV1zOmvtak/p9YqAluqrDcFpXzaQEMz5PxViCk9qR6wq74WI4
	 jFNkTxgAycr4d1X/ntCA9HDk7LT3AN+8ovApI0Tr1Oxi6ASF8xmZaurVGvf8O+iTtW
	 KO/7UfUbxffzK7IYpn7/ad1C6mghpG5K1X+YcAroKjzcmzA7dV1DmVEDzBzs5J5qU9
	 muaewUqJlM6McXtAC7Wof73EqF7V4MQLjYSuXnLF5ab77sspZmC6EkGHjEYfZU5XR+
	 Kg4Iw3kVqqNk6oZGaVttQYxVwYDx5IddXP5xCJGlvSrvKK4pYtkKJXs+snsUIYZrv/
	 LuUh1ZUEO9+Dw==
Message-ID: <sashiko-outbox-243552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] usb: dwc2: gadget: descriptor DMA fixes for BNA,
 found on Sophgo SG2002
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vadim Yuzifovich" <vadim@yuzi.co>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201142920.49830-1-vadim@yuzi.co>
References: <20261201142920.49830-1-vadim@yuzi.co>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:04:40 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("usb: dwc2: gadget: restart descriptor DMA isochronou..."): 4
  potential issues (2 High, 2 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201142920.4983=
0-1-vadim@yuzi.co
