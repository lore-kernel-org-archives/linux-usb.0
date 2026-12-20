Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783767;
	b=KKc06rQHZHInCe3aEpOBpc57vwP00ZJ896yjOS4uFMpI8u0sOL64nEeT3LT6bBorije4
	 ejfGr9CAKFwtj4dAdxfwd8ougMbd8jAqnEAwgkNQkOw9wZZCRSwXmsbLn+1+GYB2lSKP8
	 geKDTYJOnQCbJirlOszApD6Dgucfcz6W/z2mj6dzlmff2DcMBq6MwTemaH+nDh4d96A2/
	 1bffCEkVVUNDvcQYh6Nd1dsBB4rbnGOpVJMzkQ4EBACmf9Y5KEFs2T82mFA7uok7VPsmW
	 IO4pHuIRcgFBhWB3tRodAhaJLQHn47lR/qpjT2/Y5DeULBKWNPxmCuDVwrMK9FdPWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783767;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=LBh+hBVrwhCLAHGksCzDVuogb6O/7LFcVlx2+nlTeOs=;
	b=uDExiHu5j23aX4NpLXw9J+LGogD/ACi5nq5hXoeI89y4m69ntsEwKYRO5RLdKWT9MI9d
	 ed9/oo3oCCNnH/e+kNjxOvRrQdkGuDCSeo/BTxppEYix00RYnRTrDHYqSbkQPSAwIZH3t
	 imQ08PoX6R+1ju5InBqFrdaJy5BOkATLP098pZzX74II229FZe4IZXxqlA8ePiPkR4wV9
	 PWu4eqRLoJJiCt6ORpmbpGv0UPfBOAEwfH2P/3WYNyeQf0pU4SqDWFIFA0K4WATdZQvRr
	 ZSdAnPkZLAEZPuo841lF1BszjKMPrJ+L54k+2tZTrL7OvkfYaFhLztN6GWRM8AbgE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mZPUC/Z9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF67606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 16:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZPUC/Z9
Received: by smtp.kernel.org (Postfix) with ESMTPS id 990121F000DC
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 16:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783767;
	bh=LBh+hBVrwhCLAHGksCzDVuogb6O/7LFcVlx2+nlTeOs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=mZPUC/Z9D2aG1nIqOtRoxDL991+6L5x0DxChoeMm30J/AVsFsIwhpy1ncE7VUM2hz
	 +G+hJDQvAJsGPWQNV+MVwJgRZ7gxKOVf+gF6FAYSr9IN6xqDZ5o9qKOQLJmo3mB8VZ
	 gOfpnzUrF7I78F6yk1t+w5+CvKkJomRNfjbb9q+Oy1p1I+/PlCUVJ+Wbqm9ZwxhzQ6
	 TQO0U+klN8Ttg7GPDSJfEwIt85biSGJJYvnVOQPmYIrX/VDGQ4JgS/OPyByjOt4FIO
	 LfIbvQ9YdC7Yd0BJIV9c7+bXNRgP9o7ZLayjsCOu1Z9rLBLMmjgOJW6e5xN2ASoK8j
	 2ot+EdvzB21wA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 8E67A240069E; Sun, 20 Dec 2026 16:22:47 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222453] Mbox2 firmware 1.40 not recognized in kernel 6.8.0-101
 with Linux Mint 22.3
Date: Sun, 20 Dec 2026 16:22:47 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: sa7cnd@pk2.se
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222453-208809-fttuOO3CbY@https.bugzilla.kernel.org/>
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

--- Comment #3 from Poul (sa7cnd@pk2.se) ---
Created attachment 311805
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311805&action=3Dedit
mbox2-evidence.txt

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
