Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856919;
	b=Me2Pzh62V2CIBYk5iVl174TUv6f2wBludUbphlghUbS8T2aoFljvuCBn2+Xos4rYgr7G
	 AUfKULMGoVmgNcnT3GGTQU+98SUqnc3E5SAau8KivXvq3OMnSiauF0cRINsA6VjcJtD+j
	 y/gc973q2Tj36m0sD6l8bVNwvKHj74s4qvSM08YdYjpKi4e0VDOyV4Go+cN9uDNSPyoWk
	 /gXQ1zZQnoRBvHWUKzcuMMByuj+JmxskXa9GsKGLMOGBrJLEAWc92mShLL7DhAr6A10d1
	 v080CWBBtXIxgwXoJD7NHD7jC1zo9sBMqiFBn1RdWBhjgtbMQK7mDJdF8feDQbKjO9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856919;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=wUzdgn+mjwW35zSdJ/jDt7DAvgHcFhc58//5YJZ+f/U=;
	b=3zLTeMhxYj++99kiQi0taMO5fdGhGzSKaIj6Et7R+feIT4c+IQIkVKPTt0z6xi2Thnlg
	 kdA0WWfhtKmivmGVBB8+XvPqwkVDGhzE8dBy72gbXOt01jLqIhCOw17SI3Rn63fSIhLN5
	 Fb9sEYjC51Vg2xWEGeaLxKSeRYpo7bfmVsYS/hkYK/BVxQI1miYeRzpaJANT1Is08xAud
	 Mgm9kUD68dNleWyH1xZw8ZckQl7AAYe3ExRIi69Vew2nycdoW7orDIhto96ks1kAuWxSq
	 cYo7ZFSR3hyM7e79bhr8tzoPb4/BBbdwPaVFRDj/g7UBXaACa2Q34LYiXRvdBJ84ZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAWvGmAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE4C606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 12:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAWvGmAW
Received: by smtp.kernel.org (Postfix) with ESMTPS id 47BDE1F000DA
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 12:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856919;
	bh=wUzdgn+mjwW35zSdJ/jDt7DAvgHcFhc58//5YJZ+f/U=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=BAWvGmAW39tfEzCMdK1DOeonyKnej1/Y9iIyqphcwuNTw19pC1tFrtyARXC5coQtI
	 6etQVLpPgZgYcSdlGTCAhNoy03/ypB/TnceE95Npk8Lhjfm9Cng72gs0uVaKxStL8e
	 g59BnjUSbwkoYY19pkRx75sRiwncV91WrLkVVf/2/vPGPNtfgVRDTNq0ntxi/V0wTu
	 HBvXYjcjM+Xxm6YFJJ5eXQ5UQjhZK2qw6xXTbf2RWLTJ0EuEbm9lZhRLvBX/vy4nt/
	 6Hd3lZoeZLY1DlUsVpbkbXXgGYruwjtDgE3VmTTIpZboohbZKt0h5n57gKAAifxezY
	 NyIjYQVPey0Ug==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 3D390240069F; Mon, 21 Dec 2026 12:41:59 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222453] Mbox2 firmware 1.40 not recognized in kernel 6.8.0-101
 with Linux Mint 22.3
Date: Mon, 21 Dec 2026 12:41:59 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: aros@gmx.com
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: DISTRO_KERNEL
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: resolution bug_status
Message-ID: <bug-222453-208809-smg7j0vnRv@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222453-208809@https.bugzilla.kernel.org/>
References: <bug-222453-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222453

Artem S. Tashkinov (aros@gmx.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
         Resolution|---                         |DISTRO_KERNEL
             Status|NEW                         |RESOLVED

--- Comment #4 from Artem S. Tashkinov (aros@gmx.com) ---
Can you check whether 7.4.0 or 7.3.10 work for you?

If they still don't please reopen.

Vendor kernels aren't supported here.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
