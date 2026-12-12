Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100684;
	b=Z7ZgoAqGte0ejdVpInyrERkXXZIUWOrPblxpA2vjAzEzVFllSj50V/77spsmEkbj9cw+
	 CTXZdG4M1TmWKV71UE4PUa7V/g+oZ+KgWPzpaxCBt2Vyno1iOnkH5GLJhwUhEVV7CzV60
	 4dpwkzOPnNHfuDXWJw3SOg9yYBKbdhEOHwl2J6Qc4OKCzteeMoUfxooY+dcXhM6r2XYbL
	 4SN24EzBdnDAB8YtYniigXQ1XcowhEoIoM66wEUMaeqPb0LB8qTxb54Wn+udeZcaOfH9C
	 cEDKV6r1kqjvA09lqUh6ujNkBy/cT7vzAhobEQg/mCJ0XNOpZqSlcAd8z9dm1JQloCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100684;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6cyQ1lX0l+/DE7cLaxKhPgQ+jz7mPdDDk34G/bPD/vQ=;
	b=nZXzuq0aemZkk4GGcBeMrO0b6QLKeURblYhH1tVKFfzBudWyxgvjKBMY+tE7TbgsTrwL
	 +8RrDiH8T4RYg5hu2Kw77tCPb2QMCfP+L0ebgd6JMn3wCNLX5pA6plrWvJN9FT1QiPhUL
	 eJPH6NpwqZrMSqzRlVwZxkSdDmTErKuHcq9/2kUd600QmZ4gocsuS/Xy+3W9wIB0YQs8H
	 4TV8AGfSBTS5zvyuhz/YrdKTq3asjyMdHpY4SK3/vv2pH3Hscv5W7E6E1FV3ZGqHegL+g
	 GbOoceW8gg7gcA1CcmQITokAqbMmp/ZcQ/3igiP74+tMir8ZSGrIN0JH1mk+yo6rMWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SRQAeqU0;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9253B606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9253B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=SRQAeqU0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797100680; x=1797359880;
	bh=6cyQ1lX0l+/DE7cLaxKhPgQ+jz7mPdDDk34G/bPD/vQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SRQAeqU0lGkEAOW9oBcsS9Af3255i2YjogLIKX7nEO+BLQtw7oNMlILRftavlRxcP
	 vh72bx6BOp1CE4oHYgdrleNma8nZ5ZVO6Ax9MuBEouz5u2k+8xVyJSBXfiLME1mUu+
	 Ykmp7/yE8lKyqkX4v0gY4gkZDrEjaKxf35wnpXc5D9vrZfA0bjhlg1ZYCOt7xoOIkK
	 HTL+z8jGz8jfQ4VQiqwMOVRkBTFix/TLwEV9gxixSeJq9W6ltHdFTMFhpS+sKATUE4
	 gi3Z4Ra+SGZeoMEpI+kt796QdYXyofkqYVRf7n/ypcIyulVNeIBQv1Mr8WFuP86Idv
	 qpiFkCTdZaEDQ==
Date: Sat, 12 Dec 2026 10:27:36 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Suwan Kim <suwan.kim027@gmail.com>, Anirudh Rayabharam <mail@anirudhrb.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 0/4] usbip: fix use-after-free and cleanup bugs in stub and vhci
Message-ID: <179707125195.2941208.7396187423049414477@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: f9ccb2beb03e2c900b739c7cabbcba625eca142e
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Four fixes for usbip found while auditing the USB passthrough path of
Qubes OS, where usbip-host runs in the USB qube and vhci_hcd in the qube
that uses the device.

Patches 1 and 2 fix use-after-free bugs in usbip-host that the usbip
client can trigger: CMD_UNLINK keeps using stub_priv after dropping the
lock, and the submit loop reads priv->num_urbs after the last URB may
have completed and been freed. Patch 3 fixes the error path of
stub_recv_cmd_submit() when an allocation fails. Patch 4 makes
vhci_hcd give back URBs that were unlinked but never sent when the
connection goes away; today usb_kill_urb() waits for them forever.

Testing: each patch was tested on a live kernel at c7e6e95444f8 built
with KASAN, UBSAN, PREEMPT(full), DETECT_HUNG_TASK and FAILSLAB. Two
2-vCPU KVM guests were connected over virtio-net: the server ran
dummy_hcd, g_zero, usbip-host and usbipd, and the client ran vhci_hcd
and usbip. Each fix has a reproducer that hits KASAN or a hung task on
the unpatched kernel and passes on the patched one; each patch has the
details below its --- line. All 5 attach, transfer, detach and
re-attach cycles, 18 testusb runs (bulk, 8-entry scatter-gather,
control and queued unlink) and a 1 MiB byte-for-byte loopback check
completed on both kernels; testusb hit patch 2's KASAN report on the
unpatched server, while dmesg stayed clean with the patches. A
userspace ASan/UBSan harness and W=3D1 KCFLAGS=3D-Werror builds passed at
every commit. No physical USB hardware was tested.

Kernel config, reproducers and the full serial logs of every run:
https://github.com/faycalbaklouti/qubes-os-security-lab/tree/1b27a25deb3c67=
f9230574118a35f2757f807c9c/proofs/linux__usbip__stub-rx-vhci-four-fixes

These do not overlap with the usbip v2 series I posted earlier (bounds
checks in usbip_common.c, URB flag masking, stub_rx length and SG
checks); patch 3 touches stub_recv_cmd_submit() too, and both series
apply on top of each other in either order.

No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The change was prepared with an AI
coding assistant.

faycalbaklouti (4):
  usbip: stub_rx: do not use stub_priv after dropping the lock in unlink
  usbip: stub_rx: do not read priv->num_urbs after the last submit
  usbip: stub_rx: clear the URB array on allocation failure
  usbip: vhci_hcd: give back unlinked URBs that were never sent

 drivers/usb/usbip/stub_rx.c  | 53 ++++++++++++++++++++++++++----------
 drivers/usb/usbip/vhci_hcd.c | 47 ++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+), 14 deletions(-)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a

