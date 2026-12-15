Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359517;
	b=l8626/YDPPSZYxWxTGp1efMc/IcHj5DBRHTJJahbfm3OI6alWJttQAMOTnhl8sEbOHcQ
	 jW3H+sGi7xi3Ufqzkbp3xAMlT51joG6tI0jLSuLfWYEJ63r/ZhEHrRAHJ7hgbuy8eYTvG
	 j6DaOapHbrU21ITt61I8uq7wxRNIoYMTMmUKlQTkC+1cHNkEYaEGCXbP+Q7NFcRqDaSK2
	 OcMkUUM6b0LhLyw03ml7EBL8fwTeWTWVXY72GHqW7P08WgTjH9FSEMhUHizBfRVHlptnA
	 MFFtBh+K8V3wXc2wfL1/wUNbKps22DBOhryfSnY/gwkZbm5ESrjTlRQLfXqwLJJHgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=naTzeo2X2DF4FL7eTi6loff/9Gv260MSYJs1UkQgNt0=;
	b=FQwmeuq8KTyKaV00AIDI3Gn4jc7q9b7erD7evSxJ3by2O8PMVAfYGxNmjoKTT9YycVRF
	 g5COZqNWAB3hBr3A4F7bWI6hYTsnOh8dT8EizTwXvNxjlVCFCD0RnVwy6Da8pGY7ATWt9
	 iT00UJj4DXuu0NMzaaDvj8BROpWdH4VRLUbVA1/wWcYpObCYhcwhBln355vbpZaTi3PXA
	 bo0k3JkkUTNZYr7K6ffu0YbfQyC3Y8a92LoP/9KTByrcHVoo/iIyE0qZ8e2brK7VVTZE3
	 tH5b/ibOYM5roWhPXB/S5XtJ0HAPWfmltU/tqlGgZYopbkwSQvEa8RcoJNsmtzBQV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyjsthUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBAF606A688
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyjsthUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45CEB1F01564;
	Tue, 15 Dec 2026 18:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359517;
	bh=naTzeo2X2DF4FL7eTi6loff/9Gv260MSYJs1UkQgNt0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WyjsthUDE1kfySq9wxm3poZETgc6IMvBj8b18QC7dNJe6hk05u4vutn4esdgqDExx
	 I2t4uTvx0A8PmviraOfiJKNkgtU3zy4eU41pYXh0e3aNP1tMYB6JOJGhIs6dktZ/zd
	 EcznpTtU0mNZK55TvdEsoKqoupbn8CGhYP1rO9d6S6p3BOBG75UhgBUM4jah+rDPwt
	 1HEF6LuCHz71RC43WBzXrgLnC8EofLzBBYtEixBWC0DH+GrEFKsbvz+iHIWOQH/E/7
	 TPwX7/dmYTQbndgf4IzIu3MB9sY98WwYiMtX4S5g9wx/VDulTOX96N/fIxTqt4+tDP
	 vJus5GIMe7rEA==
Message-ID: <sashiko-outbox-271241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/9] MSI Claw suspend, resume and ROM commit fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 18:31:56 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 2, and 7: no issues found.
- Patch 3 ("HID: hid-msi: Keep RGB state in driver memory"): 3 potential
  issues (1 Medium, 2 Low)
- Patch 4 ("HID: hid-msi: Track queued RGB state with a dirty fl..."): 1
  potential issue (1 Medium)
- Patch 5 ("HID: hid-msi: Add a commit attribute for MCU settings"): 5
  potential issues (2 Medium, 3 Low)
- Patch 6 ("HID: hid-msi: Re-init on reset during resume"): 8 potential
  issues (3 Medium, 5 Low)
- Patch 8 ("HID: hid-msi: Defer RGB updates while the MCU is sus..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 9 ("Docs/ABI: Add sysfs entries for hid-msi"): 5 potential
  issues (5 Low)

Detailed reviews have been sent as separate replies to patches 3-6, 8,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215181251.7422=
56-1-derekjohn.clark@gmail.com
