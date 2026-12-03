Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322651;
	b=tTPteOFH1RUH9JnXvp80CiFH2SQvR+zfIpAySlljvQH3OIxPmUU5HNnShW/sF+IHbXAn
	 jgqfx0CYbr9PBGZjQC84ejgR/1qMQ+KBkjzUEQlMsK1pLoaK64glbdF6zUhOBL9goldQu
	 RmNyQkiF+KlhSq0URaxdiEVc/d6YrZAbRguijo/iIb+9Hu868Bquq2ibgBwgX75RjV1cx
	 WBQ6pOOG8NUmmqrgpUa+gBW2GYkAyc8kXHDuvvAeRY6EaLTBZh9R+UNrJlEoWN+q8pXZX
	 mEPHQx4mOYr/QiPZxBgmh0bZbNvLVG3THg/WIt59rGihaVzFlJlNtmtjgJcUcjkFKTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322651;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=eNnhKN8/eH5Ea6cfWnoZ9wHUgr1FbqZrr+WaoeIoiqI=;
	b=0ZsJRzBUiyWQdj/aIxbf8z6KMb7xLb8//zA/9tz/Kv4dd9BRPDSi+9Nn0OLhBOBAzWdz
	 J00rmoJd0R19s2lKXcWC0LJOjcJAqnstXmIL0GRtBHQb3aRAsb2F5rfYi4PnkliEVx/sD
	 Z2fh3297YHXvTrKzPZQMEN+P6ko0/OMuaW3cofa/iZOCgf8bLIUpi9+AoIrB+hllRJQKD
	 PnzI3A/ZxcQiKuwDpOg/X7P2rIfhITHvtlwgFhHs8I/FvYsUnyDMThuMr8BFgNHIHu4L8
	 CTr1GofMlXkuGSWf5jHkhzjrX/rpTBhpgeGuxPKlf8aNAMqKGRfHrnQ7351a9Mr7Cog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFhZGeJV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680C6606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 18:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFhZGeJV
Received: by smtp.kernel.org (Postfix) with ESMTPS id E98D31F0089B
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 18:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322650;
	bh=eNnhKN8/eH5Ea6cfWnoZ9wHUgr1FbqZrr+WaoeIoiqI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MFhZGeJVGJX9sJuGUXb0/i20JKOZfIrXKVwa3ReGx51q2U8CTyke0GicADylS0zY/
	 ZWMdXXL7SHbEYTyonoWKYC5chlLq+j6mFd07wRSwhWdwQWKeHNuu2W55ff8vQ7jNxT
	 TC7fuX0ii7HIh2QNiaSsWZwxCGgGqpGpQDufYQ6s8EkfJ3JAtZjeszzMcw4p0Durf+
	 RZjtZxsPK3b+e1VsBmDdQLPTXzP6U4v5539zCoGNfoYjedxNwsAZc6hEXqB0cELQTD
	 6JDW7nu0Ps2llmj3Yw+vK11iarFlP1C6N0o62l6cQ/qqtrWSXJnJP1q7k+Tz5wmDVt
	 0BWaoatZeymSw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id E6F36240040C; Thu,  3 Dec 2026 18:30:50 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222298] hid-steelseries-arctis kernel module not working for
 SteelSeries Arctis 7 1038:12ad
Date: Thu, 03 Dec 2026 18:30:50 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: martin.oberleiter@netixx.it
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-222298-208809-5V7RtR6mHU@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222298-208809@https.bugzilla.kernel.org/>
References: <bug-222298-208809@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222298

Elisanet26$ (martin.oberleiter@netixx.it) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |martin.oberleiter@netixx.it

--- Comment #5 from Elisanet26$ (martin.oberleiter@netixx.it) ---
Thanks for testing and reporting back, both of you.

I've sent a v2 of the patch to linux-input today (2026-12-03):

  [PATCH v2] HID: steelseries: Fix Arctis 7 battery reading 3% on overlappi=
ng
requests
  https://lore.kernel.org/linux-input/?q=3Ds%3A%22PATCH+v2%22+s%3A%22Arctis=
+7%22

The code is unchanged from v1. The changelog now also describes the -75 flo=
ods,
"disabled by hub (EMI?)" port resets and disconnects from this bug, with
"Closes:" pointing here and "Cc: stable", so the fix can reach 7.3.y/7.4.y =
too.

If you can, please reply to the v2 mail on the list with a line like

  Tested-by: Your Name <your@email>

The maintainers give a Tested-by on the list more weight than a comment her=
e,
and I can't add one on your behalf. Replying to a list mail works from any =
mail
client in plain-text mode, or via the "reply" link at the bottom of the mes=
sage
on lore.kernel.org.

For the record, I saw the -75 flood and the port disable on my own 1038:12ad
transmitter with the unpatched driver, on a root port and not behind a hub,=
 and
not since running the patch.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
