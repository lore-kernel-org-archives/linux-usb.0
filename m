Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164777;
	b=uOkvhGfbdS3xIvncg2BN0uwN3+k5CD9QULXynkD8VMmXUBgevtUrjoCtJaTJpmq9oaEO
	 Ce3x+naJuZtqihjIG8fcZtP8xobc+GwhfL+cc11yQZZYHg2qDv3HaMFCJk0EOysvuPcAt
	 hfIUmG0kmorUK8zwzp843HeIxISlrMnhtS9PPyoR1B+XpysdPQP+qUKyPmhIXAFFqExWw
	 FJIeiO19bfpQqeAEyJEiY3Q8fGk6bwWNzhA4JY7P4T+tq+NpPVuHiWjKMiBPN+++QoDlQ
	 Jn6bVH+NsHzMXvDv40AcCEHEocMA8IeSx9XiPA8iyQ7yetbcQGueGFZlioecCGfAyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ncqa/kQ65/ugYWTC9HdnPI0kCg0b6WsrVqZEs99rkXQ=;
	b=yoHp74dck1eGb7NeWXJcTpNdEeRQul6ilIF7Bu9Ht9P45FJVs2UgRrboZ///Pce2m1V5
	 wuTiNxZDEa+LJcYEdxk02/latp/Uu6JRgPUDrXapYOr31i4SA+H7bkdtei8F3g49WJ6Li
	 3GprfXrwZXOwAfUv4DFYhAqzU/iKWeJ1ntIg9R/n6Prb2XXfLa0VtX0newtdPkO2qBdoM
	 qIPJp9ClyFZ7jzvOA5t35JC9cAJqoVaZmcLn3gc85EDZUSsr1vr/kfobkCaz6Vr1vG2f+
	 ZHCq2vgQG0OGFayqjQHCBcKV5/sDB7bUOwwJN7DmGkwSvH+jTXj4SRkmu+DE3yxfftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDDa8g8I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F3F606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDDa8g8I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01BF51F00936;
	Sun, 13 Dec 2026 12:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164777;
	bh=ncqa/kQ65/ugYWTC9HdnPI0kCg0b6WsrVqZEs99rkXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDDa8g8Iqj8t9dF3/ng7URVTc7k1kjHYfH/WzPqlq9h4doXkJJYCJhdVlOG1xMlSv
	 VIPScfgCVcQJwzDgabHVcFIXCVd4akVFel3KA1ULPDLROxP3eCmRKpZD5Yeuc3urpI
	 W6BipEjuMVJmX5Y+awt9dJAxBWOEcd+OX84RyckFPu2GqdrZshJ0IROWbAcLsdDRNg
	 qTLcZyy4r0E5yslVtsEcZdL3Gbn9Nc9fcSG7NYYi1Bo/NKAOypVuIytoaQ7+jm+tHr
	 xAiD5xd9Y5zaawK8SNmMyFHjP0clHWkZctBJ+zCibSFzIGGC7kRkrSKt0NJi9zjCdD
	 KXNG7hXI8pulg==
Message-ID: <sashiko-outbox-266761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] usb: misc: usbio: check control IN replies
 properly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213121629.415179-1-vineet789thakran@gmail.com>
References: <20261213121629.415179-1-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 12:26:16 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213121629.4151=
79-1-vineet789thakran@gmail.com
