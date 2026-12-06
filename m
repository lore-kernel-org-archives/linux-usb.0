Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517136;
	b=MQPag0TPl2h1xDoX2FxMh3jr1YPPh9RrDTGMLklr+bDYS0MKDZ7DD/9pPRTf0dfOaHI/
	 gUl0tgTWdKAa/4w8lemCVQkAbXfswr7eBWchARDmxVbfNak0TKFWX6KuSySxyPP8q9yrF
	 slE51mgYaN13wHZ3m4jYnba5WO27reKul/hFWzBnI6d0bUvTTyZ7h9Ce4an/u5uotT5qd
	 o07SZ7ZzA5E6XcshXlrt8FHQKTlAghOXTQNQ2I6m+MJEcNBJNNWuoFZIXWz1mL8xRgcDn
	 FgJmyELFK8kV/UgyEEG9wCNCtQQQj7MU8b0VixOFYO1ksiiGoupfQBXRGt2zZbqtqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Z2oCNYyavWbwc8C3laSlyeY7j+JOZZFlrbHQZYqd5LA=;
	b=SAujD/eMV5KdZI0w7J5K5kk/Av+x90rO40Yj9Fcku8lxf6S2ST+b+8ZKqs0AtMXTW0HS
	 HBjT89vMzLgqCe4ZVzK8cpGBlolP21xYjTN4rHESaNpu/n4W54MDcizy/xcumCKZREenN
	 gWUt5FlZODPOnfTVkJoMBEYngcQ1w5oh0hSnBdy7macHA6c2SIbxaCzY4ZKWj+dRJZmtU
	 8ORvTDBO4tufi5N5e0h+thXhLOwKSHKp+SzH8/6oa4Khz5tssvVy7RVCN8IR3NPih9iTw
	 PN1RemnytVwWJHG9+fb7t1BXR4I3UaO1Br9cb5qyaAgPM9cdHcrsENAY5eEtzsGBfmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAB+AEpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36447606A330
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 00:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAB+AEpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5AF81F0092B;
	Sun,  6 Dec 2026 00:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796517135;
	bh=Z2oCNYyavWbwc8C3laSlyeY7j+JOZZFlrbHQZYqd5LA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAB+AEpTybqKSH177CUKqOHSW8u4rXO25EtFaeciaCJExQOwrkVjE07ZqGdWxHLHk
	 tXZSQbybp9y9YUUSAzrbuS6P5yHfD2DC9dCKfnnSmNzp6fh1Gsbq3/UfHS6TfAYIAy
	 7U0GGlvS7DhOtU7V6crnZsN30nQ5ilWD97zRKBuYJFcdrbpLCxmqKckwykhGuvKrR8
	 Ss92AczmG2eJDL3YE/XGOcBIDBASCmDPm9O7R5E73Qej1o7p5oQCztFxe6DHc7t/Bo
	 yY4l+etKhUwD1wIg3y/PdGAd9TpjJwSs6F5sulmXt4n526AJmEfV5i9/KTAqBlh6Hm
	 uBToZbyqmdRbw==
Message-ID: <sashiko-outbox-252018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] USB: serial: ch341: fix character loss at high line
 speeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206001844.14858-1-ms1qaz@gmail.com>
References: <20261206001844.14858-1-ms1qaz@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 00:32:15 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("USB: serial: ch341: use more read urbs"): 1 potential issue
  (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206001844.1485=
8-1-ms1qaz@gmail.com
