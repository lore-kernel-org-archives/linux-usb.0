Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589246;
	b=GxMPOcxzU2++6XQaMt3IEC4seaGdQMwisJ13eMqWL3xZ/7UoRfkMZTUAeYMMgTbubZ5l
	 5gZhsQjaRpbPfnYYEwme5d6N6G5oc7L/geVNnY6GD/4sOHs6BzRudnNSByHAF/iedSchS
	 csBw0SQGUKPpnW0X7kmsyfAxEcWrXnnhWLJNU0g2Un5DxZ5UribEV7s3DRX5AxKCgWeau
	 tSENhTXGbU8UFs3biaz0RE1dqgUhFnHtcprdWHfU8Vp498Hv0ZTkNYi7MUFbP/VQrPytZ
	 uzzlTXbA/98jd2Vjk0iQ40fCgZwKnZWyWBv0o78D4LfwymHIykwPTinhYPA+uzm3yxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f7w8Ts94rlpiRVwr+lO1BIPrmUPzLhwAqmf6ndS7IH0=;
	b=1LVSLooPLxngPoXr4Uk+d/hWfA4QBU0h+nI5uWcQP2YW/0P17srf7bDMA8CaXA1QYbSl
	 7gYqrCQanHH5okyzsWJLA50gM3q2nCfPDq63wGKqo+Q8kn4kd5Kqy7e97DC0dPrGpHVIR
	 +REu/I4ifxlc+MZTms1w4h0u5bFEkts+Lo+gHlb/it5xoS6La2klAbrPZDJ0GqFhCYzCD
	 1x+Fy+2ZVZPgncIWrjNdgOu5mAcfLrC+ohXde6CtyJIj/sTyV50daKeMww5ld657Z/7mN
	 Y9h2mFp0vL3g/xcaXDN585sAA0rC+4NTOb86QIrJ0VQJEVRLrvcGk03DlQ5aMXm9D7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6zDVtNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800B5606A689
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6zDVtNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F22091F000D9;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589246;
	bh=f7w8Ts94rlpiRVwr+lO1BIPrmUPzLhwAqmf6ndS7IH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6zDVtNZ8heWdwi/eh4Q82GyQr/5zcRoOgQq1DQ2w2rYFz0LV/gH8CRj/GC6XH7E0
	 afQe5/lxmjXGkksxEp9++vfgpZsKSB4y3rSHgJvuBs8X519w1EyFHcorqq80sklnmF
	 OIvIOgFyRR0AA+tEF8j3qow7f+9iD0b9RpG1g7NNRfCOW+xjZfkJRsLBhg8McizEOE
	 IyYZ5kqZsgF+GmO2R6hWKg5rGnalWS8rcWzwtz8uNQiM+5uOMNI2/AwiqKzTotmkfF
	 Uvzrfef23FLkHlIS4INzsShnRVnEie0UJyVQ2j6R0aGTZ7cv16OFYPLSUCGoIF7pxX
	 Yhp5xCWzEB6nw==
Message-ID: <sashiko-outbox-277288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: reject root hub removal before
 unconfiguring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiva kumar Martalu Gachanti" <shivakumarmar@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218101641.3284611-1-shivakumarmar@chromium.org>
References: <20261218101641.3284611-1-shivakumarmar@chromium.org>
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
Date: Fri, 18 Dec 2026 10:20:45 +0000

> Writing to the "remove" sysfs attribute on a root hub is supposed to be
> rejected by usb_remove_device() with -EINVAL because root hubs cannot be
> removed. However, remove_store() calls usb_set_configuration(udev, -1)
> before calling usb_remove_device(udev).
>=20
> As a result, writing to a root hub's "remove" attribute (for example,
> when userspace such as usbguard rejects a root hub after an -EINTR read
> error during suspend/resume) unconfigures the root hub, unbinds the hub
> driver, sets maxchild to 0, and disconnects all downstream devices on
> that bus before usb_remove_device() finally returns -EINVAL. Because the
> root hub remains authorized, subsequent re-authorization attempts are
> no-ops and the bus stays unusable until reboot.
>=20
> Check is_root_hub(udev) before calling usb_set_configuration(udev, -1)
> so root-hub removal fails immediately with -EINVAL without altering its
> configuration.
>=20
> Fixes: 253e05724f92 ("USB: add a "remove hardware" sysfs attribute")
> Cc: stable@vger.kernel.org
>=20
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101641.3284=
611-1-shivakumarmar@chromium.org?part=3D1
