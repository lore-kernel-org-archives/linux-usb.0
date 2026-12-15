Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354916;
	b=h0k+hpJKbagmh4PgqX8Wk4fw/Ru1yGGdH1GTzwlRhtZTJWTuT3b1ojU5itYVfg958gVY
	 y6RpvCcRVS8lgvF/4WKg40k0BkbL4GridWmfX/ZYXFDH1wnE9Ym6lna2btbS7G16W0bLR
	 nXY3rvDccAaaNS++1TVd1OctIaxRZoq1APgpNK86JGlW2c/6G8mY9N7C+hV1thuqrpkVH
	 L41mS6A3wpD1c/6ybgFNheB0xKLypSrIj9uYnyUGQCD2QnfrKGbSD4M23vXBGp3sL/s8T
	 wzKujG5ue8IIf27HgMm8Lx1t0qH6lxAK8/0im3TlvAUuay5dcCgKP4VxofHxpr67NTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
	b=fDiEkosbkKVYcpZEmTPvkb88ctc8yhB6i5PEOiJUQakCq3uptWwdnvBDv7oHtME1ikay
	 i+40pYYbcw5ZZr5VA3NXdSsxZLqtm7a/kTRk/8IPR3tAcsYmvjgUQlAWyRiuoLPKUvDAc
	 mMff59GEUzrS4aT7we7pIJxcPLJD0pErL6pCiKvoZVmYlbl059/ST3ex2UuzbCYKwp4PL
	 YPcKnH7e4wj2cRl4w9EIP/KwOB/6XP1f2GNBf9nLE1x6PZwn6WASjIWsFCDKMNXntUgGJ
	 W3WuHpxFaRtOiWpsncaLdJfZKKXNNTQgvYeQ02wGFojnVt8DUoIRe/QgsLLiYihg03A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEARuXOI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2043D606A322
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2043D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEARuXOI
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so689803e87.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 09:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354914; cv=none;
        d=google.com; s=arc-20260327;
        b=h1HKplFlRLBTAZZLAPwc+UeXFyGNhftawEZWKe1qpzOpjpzZReds7+zcj02Oakw5+P
         fQT6+Q9GnfrP0bqhx0z7lnWrEHncyKY/H+eGWev9KnwBTeG7l/XvK5BguaxO/KakJgW3
         MN+H9NL3kf3/job3YFcI5fKAIlL3olGSQlwmtcflCkUWzHcJHcxYLVg4/yb5WRSL8wZl
         d6HRvwVoQyZ8GeZy27UNihKBUCaYE2lIeEdWl8jc8qNral5uKlB2vqpp8RgWcVgESTIO
         MDMmAIxGZzZbNuDQDJ5RiJzddCMjDvy97hmSERHxu1+tTj3Ml+oOuFxNntAgS8P5Dhio
         3apA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
        fh=kALLOG1eShzazC47wIQErkluI6Kn/qZQZotrT4dpYsI=;
        b=X1jfBgz5IWyJ9errQ9pR6tXqm/awlM6TSpv1cqpMlHgm801ka9kEEFkW69mN0RQJrQ
         Rpn6dm572zIAqUuUGgvi/U/17hZX0wYW2lOZXptSKuarWA5dNWAOSz44SMJz0Pa7/ve1
         nTCMs+BNyBfv+nRyzreo4k2z/Yf6Y/kHSnS/Zzx2JhokE6CSJBH/HH5Ru0REKZdTVO+/
         yqcEoyW043oO+iJj88L+BBt2gsv4cV6lEYFBBrV2QwoXAerZMvbWUo++A9MDClvSRYlt
         ZAuaxsfAHhbdCLQQcRkhc0lypAIOs3xT85oIdRROrUlJVJJUWuPfbEPeDnsNesdk7P2I
         Huow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354914; x=1797959714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
        b=sEARuXOIX+HPruEdbDIFyO5QQnuK2NKbQS12rXCVlRB5jWAlvE6GKWl3S90reUiF9/
         Vmrfbmoa9bsTKD1uTSEEmm1SFxEhVEwz1Qo0zRissNXWvllsBx9MIgCaOdM+5PNKo77O
         rvnKg37Rk14j7nOqv2Zj0NWxNq2KAmorFNy/ntDdaA4gr5LlUywZ24MsRr0vxZ/Och7b
         4dsX9bc6kCfspJpYJEo0cX6UQ1NYGmbAxc/tPjIIDcKaMzAlfS+YE3O76QlQMg+vVj52
         llvWClMLFy6JUb0qK0PjeLMGEY2ssnzA2jA0PEVxbF0WwX9CKECjJpv8j0ujWArggqhF
         3VtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354914; x=1797959714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
        b=AYrAkr7IgBDbPS23WmqTeFM7gvnxRIgretBM6CR1t0AAY9A+2JNwc94q7tqo3FdVZI
         QiV8/flnacQZgEX0NzjOAq+/NZRj6X3F60Q16LYMQlW0dexrnTR9M2JB+8WdmpliaBIL
         M2YrfO6lv/jV9+2xuZI4JvNY7//f9DPE+QSb/R/nrOVgJPf+f3W/TIQub44j54fpkIpE
         5IErLG2xQraNCc7bD5MW2K+zA/aYxf8c+syQ+xmRoHCH/kjX/HPXSBsQOzU8ho+dvQHe
         JWmx6HhSGLeG73df3LZYswsxmajYqOmAMsScHrPz9JiL+O5euRW8IedT7E/pA0e8E1pq
         wh+w==
X-Forwarded-Encrypted: i=1; AL+hErFBXz+PVT4zy+JWjIUVB9ePqC+CKJjqk2MRyMpQdUNXvTTH3feEZbUXqdnLTSqijxpM8bLjwDdbFMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTw6YnQePxtffyrP7lfZ4duTQk+iQDVDEX8JHNv6S2V7Uoyp/Q
	es05DQluEo5pX4+t/bLiZCP+gwuzcPiBGYSo6f/Xp0fd5/yccYo7TXd2ccqOimEdxfPpLSVjOHu
	0HVGAvCT9tj+klowMrR3BVNSaVzh2sl0=
X-Gm-Gg: AZFdTZfeP7U2PKbxge886H6OMifMUwiKg0uK4oBTc0teLkLeahv+1PWqasrb+kTBaU9
	vANztnJ+EcmWaw39GiKscTXneN+DJoPlz6VHiMoN07zgqv2RfkBBpos0EeTVzYDFDLg+iJgJrTp
	opS3IIJ1/cLSCsKdeKc9vzqq+2s6Fi12bqaDdrDXYiJNz9HsukNvw1XTyVQVD8ANdH4BmE8KXnH
	HdcBZgum/xE7+/UY2YXe31M41aXrl76nxFXO0RtCIndFeApSWxi2mItB+m7w+PdHMZljBZqy/sr
	wUkHh8b7RXqbAk9OBtmBZI+mFDaVAen+pYK3kZ2GnxsUMFven6vUic8i7FbPUI2Ak4MhKGoS1V6
	LnT2iA7iJgRvCGBxPy/9/+Psl8tOF0i/NAiSxgAhJaIeAQMsAycWk7Pb3nx2HPi8Wg4GxaWRj3i
	4uGtZ1vg1lrQBdctjRqKxAPCVrvIqln+cclEq2lPTXNcZPJRJbC4bKmM2tqELKW42fKTuuk2mdT
	zc3KJ8TOChMNH/TTy2Qz38=
X-Received: by 2002:a05:6512:3355:b0:5c3:3b88:33bb with SMTP id
 2adb3069b0e04-5c5184850bemr2997218e87.4.1797354913748; Tue, 15 Dec 2026
 09:15:13 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <bug-222432-41252@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222432-41252@https.bugzilla.kernel.org/>
Reply-To: bjorn@helgaas.com
From: Bjorn Helgaas <bjorn.helgaas@gmail.com>
Date: Tue, 15 Dec 2026 11:15:02 -0600
X-Gm-Features: Aa3M54oRyp9VDGygQMiy0fgOA3i46YGGRaXg-Qzpf8b10Wezb9VpCeTmgsTRiMw
Message-ID: <CABhMZUX2Dpk_DXMiSxRNaCgBbYXYb5GOUVheP09L1oTHk=ZnHQ@mail.gmail.com>
Subject: Fwd: [Bug 222432] New: Lenovo Thunderbolt 5 dock disconnect leaves
 JHL9480 bridges registered in D3cold
To: Linux PCI <linux-pci@vger.kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Mika Westerberg <westeri@kernel.org>, 
	Yehezkel Bernat <YehezkelShB@gmail.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[+cc Thunderbolt folks, submitter in bcc]

---------- Forwarded message ---------
From: <bugzilla-daemon@kernel.org>
Date: Tue, Dec 15, 2026 at 11:00=E2=80=AFAM
Subject: [Bug 222432] New: Lenovo Thunderbolt 5 dock disconnect leaves
JHL9480 bridges registered in D3cold
To: <bjorn@helgaas.com>


https://bugzilla.kernel.org/show_bug.cgi?id=3D222432

            Bug ID: 222432
           Summary: Lenovo Thunderbolt 5 dock disconnect leaves JHL9480
                    bridges registered in D3cold
           Product: Drivers
           Version: 2.5
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: PCI
          Assignee: drivers_pci@kernel-bugs.osdl.org
          Reporter: nithinkr09@gmail.com
        Regression: No

Created attachment 311757
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311757&action=3Dedit
dock unplugs and the 25 D3cold errors logs

After the Thunderbolt driver logs that the dock disconnected, five PCI brid=
ges
from the dock stay in the PCI tree. They remain in D3cold with runtime PM
active. The kernel keeps logging that they are inaccessible, including hour=
s
later and across later suspends. Bolt shows the dock as disconnected.

This is distinct from bug 220216 and commit 299fad413367 ("PCI/PM: Skip
resuming to D0 if device is disconnected"). That fix skips the error only a=
fter
the device is already marked disconnected, and that bug was closed because =
the
bridge had been removed. Here the bridges are never removed, and the D3cold
error is still printed, so pci_dev_is_disconnected() did not cover this pat=
h.

Hardware:

=E2=80=A2 Samsung Galaxy Book2 Pro, product 950XED
=E2=80=A2 BIOS P11RGF.057.230404.ZQ, 2023-04-04
=E2=80=A2 Host port: 00:07.0 Intel Alder Lake-P Thunderbolt 4 Root Port [80=
86:466e]
=E2=80=A2 Dock: Lenovo ThinkPad Thunderbolt 5 Smart Dock 7500 - 40BA, USB4,=
 vendor
0x108, device 0x234d
=E2=80=A2 Stuck bridges, all Intel JHL9480 [8086:5786] (rev 85): 02:00.0, 0=
3:00.0,
03:01.0, 03:02.0, 03:03.0
=E2=80=A2 Each bridge: power state D3cold, runtime status active

Software:

=E2=80=A2 Ubuntu 26.04.1 LTS
=E2=80=A2 Linux 7.0.0-48-generic, SMP PREEMPT_DYNAMIC, built Wed Dec 2 13:1=
2:37 UTC
2026
=E2=80=A2 Command line includes pcie_aspm=3Doff, nvme_core.default_ps_max_l=
atency_us=3D0,
mem_sleep_default=3Dshallow

Steps:

1. Boot with the dock unplugged. The JHL9480 bridges are absent.
2. Plug in the dock. thunderbolt 0-1 enumerates the Lenovo dock and the fiv=
e
bridges appear.
3. Unplug the dock while the system is running.
4. Run boltctl list, lspci -nn | grep JHL9480, and journalctl -k | grep -E
'device disconnected|Unable to change power state'.

What happened this boot (2026-12-15, IST):

=E2=80=A2 06:32:57 dock connected: thunderbolt 0-1: Lenovo ThinkPad Thunder=
bolt 5 Smart
Dock 7500 - 40BA
=E2=80=A2 09:22:20 thunderbolt 0-1: device disconnected, then pcieport 0000=
:03:00.0:
Unable to change power state from D3hot to D0, device inaccessible
=E2=80=A2 09:50:30 dock connected again
=E2=80=A2 17:59:26 thunderbolt 0-1: device disconnected, then the same D3ho=
t error on
03:00.0
=E2=80=A2 17:59:48, 17:59:52, and 21:40:03, during later suspend and resume=
, D3cold
errors for 02:00.0 and 03:00.0 through 03:03.0
=E2=80=A2 21:56, 21:59, and 22:04, with the system awake and the dock still=
 unplugged,
further D3cold errors for 03:00.0

No pciehp Link Down or Card not present line was logged for these unplugs. =
At
report time boltctl shows the dock disconnected, and all five bridges are s=
till
in lspci.

Expected: unplug removes the dock's PCI bridges.

Workaround: echo 1 | sudo tee /sys/bus/pci/devices/0000:02:00.0/remove drop=
s
the leftover dock bridge without a reboot. The host port 00:07.0 must not b=
e
removed.

--
You are receiving this mail because:
You are watching the assignee of the bug.
