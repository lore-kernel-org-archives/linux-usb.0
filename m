Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573270;
	b=C6UIcS3mdblBfJUw41KO2ZocYvwUlH+tIAkHEwe3jmTA8SEjE0NVuWyyMJAJqDgymNAX
	 jeRDtAEkvW3JjuIkG4t/NaXY/uXJZwf8FyVNkeG2YRRRGauHHhidZ1c9zHKFfRpZhoIaj
	 HdvLHckXAl87cNjHhvSdWqgjLyqqDlHiwJUHfd/VdDkkSzSHqg6ATW7ml5pTWv6IXtl47
	 KLQz0dYGcZoXmUQxO36DuFxHowv+rOnXIWSf4Tgbx4hcJpSqZ9im+dHFZxY6l0FFgt6cb
	 Inima5XbczsyLQTGvsVf0WLvET9Mjw8wEwm4BvKlxSptB1uMxpYasKS4rInVVRbyrgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6/EMCi74cPZtUWmwMUUrJUjGSWDNzL1JQdI8dvYJL3Q=;
	b=2srHGuBAuYuHUOQosXVWDw9nOiREQcKqUOX5GH1mWVBChb8AGY7tDzgXwFDdEU7KL/2f
	 rDQfxK1ka6BmVaJy72DPOcEzFIHpiKQx7nMDxxtpdiTs5dTeYaOx1Z43LYtlbkjpqQrVj
	 ccDJW3B7GmjbMR/fpDCgW8JIbyTSfxqThSEibTLELcqSIjYEQU9TVk+M76jLkBUJCL/Fa
	 TVoEvon+oBN4gLMs3jecLIs7zIvcL8QCtJFbngc1QMJ/5vWmbiCUxasX1FtTcsyfhnEuS
	 r3xuUAF+m12gvnfZFgh8ifw9JVObRzDjwKtxiODxgJhDZdY/WyKDS1Uprp0XP0gHZig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4hg8pIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C8E606A33D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4hg8pIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9F41F000DB;
	Fri, 18 Dec 2026 05:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573270;
	bh=6/EMCi74cPZtUWmwMUUrJUjGSWDNzL1JQdI8dvYJL3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4hg8pIpdhWuojS+xnJv2fNRQTkOj/thQQiKlEIpU68M4N6gMIN/Jl4PrQV8kf0HF
	 zoa9MB4XjxiC8S9lDd6frUlfsLqyArnndTurBMHJQFFRadbdY3R/KmvCCDLAcEw6tn
	 /VValZ6R1jYYUoblrjMt5TQ/ZHLW5HOFXpO50s0FqIo/c3NBiYj6rev7BFgFwwm1GG
	 WgR1BPuDRYLzwQ3X9jWVDwDMLwIYxtiLGP6WxDMCD+PxDa46FOkubG4YexsYzcBteH
	 yw6yjaB6+KsXPykf1bRP+ejOI40zYETlDOj72tFy2Ku89+RTs/CDvORsZ/mIu88lJw
	 9EkqqQp5dBHUA==
Message-ID: <sashiko-outbox-276793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/9] MSI Claw suspend, resume and ROM commit fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1797555152.git.derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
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
Date: Fri, 18 Dec 2026 05:54:29 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("HID: hid-msi: Keep RGB state in driver memory"): 2 potential
  issues (2 Low)
- Patch 4 ("HID: hid-msi: Track queued RGB state with a dirty fl..."): 1
  potential issue (1 Medium)
- Patch 5 ("HID: hid-msi: Add a commit attribute for MCU settings"): 4
  potential issues (3 Medium, 1 Low)
- Patch 6 ("HID: hid-msi: Re-init on reset during resume"): 5 potential
  issues (2 Medium, 3 Low)
- Patch 7 ("HID: hid-msi: Drain in-flight MCU traffic before sus..."): 2
  potential issues (2 Low)
- Patch 8 ("HID: hid-msi: Defer RGB updates while the MCU is sus..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("Docs/ABI: Add sysfs entries for hid-msi"): 3 potential
  issues (3 Low)

Detailed reviews have been sent as separate replies to patches 3-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com
