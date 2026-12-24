Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107669;
	b=jLtJfwcoDnXqhelkNnDzd//wUkx74aAnbxRUCg54zqzbdY0RjjtqX/VXPKJ66UVynSKX
	 ppk4D/8Wq7j63f5ngSzKyFm40QbksyYDcHkGXJOdfp+PCkfuesIfFPz8QC/9JPtECG9wx
	 sKkmWzloGJDgCvxWu2VGYLjHXN7h9HsodzlXt+gl5igPYqHAREIrEU+9dSVUewdvIYnOD
	 Cv7A48AkGqD2vHzL0+NxIyKKgNkNkSD7T1KDyVxBFdl1mVdxA3AY+CD4UZGuvTKSVphFv
	 25p9xZRJ8pEftWEy2r6LxAxBKzZiUb16Ee0yXXWlALQLeFbILn3hV7V0/b3/MNOxQtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107669;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=g8LwFm5hOxEp+nZZoYf5eNTTAB1Z1O2J/7Kzyz4muNA=;
	b=HQPXvSbErQBt1nPuggVIOn+VW9/fZFW1AMk69+M2EgLLy0eoOqH5JyDVIqTYfEmxm+dX
	 E4d7Jdua9zDh+yGrXrX1GG5/rU0aAljcUcYugu3awrpC7qeHOACUWYvaKTYbR9r/l8lWH
	 YqezJZ4sOxVrXPBXN3HIx5B9eOiK3jYkRjgdbaCGQGkX2MnljwNh1goIJ9xrH9DX4bwvO
	 fx6bbDAeOz4OJGviY4E7HnB75epCumh415YRH2tbA+28ABKnBK5S6ko4pDzIFndcV53G7
	 4hknBOnJnu+X9RrdwiM+eHqh5jdddr13J6fkhqFfRAFhvmdwBW1/8RVORUgSlZ1+Mdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzAWovz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8F6606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 10:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzAWovz5
Received: by smtp.kernel.org (Postfix) with ESMTPS id 405141F008B0
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 10:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107669;
	bh=g8LwFm5hOxEp+nZZoYf5eNTTAB1Z1O2J/7Kzyz4muNA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=DzAWovz543XEtaoI599wGnZTgVPOMNn5JMwMfEz/1/yFU+M2m8jeAMPw8T9LDM6BH
	 p7TXqWeNn3FsmopHrdIaEwwBmU85jxArKYo4MjJRMZYD3mNP8tAzLRHAMTF4VJePbP
	 OhaydypFBP2Vzgl3q68T49a1BnDgBrQbbbZhThNbW/7agOQxPnLdnmx6iIoKIa1AJw
	 2h/8NWvW75xiPh3F/92uZe56A+L2fe1kdJmfWCrwRiTZ4VJpwN6eLD769auDGHLLGS
	 N0KQOl/sKOse1VnjHg4fsznauqO4G2dpmvcs20IJOHdDi6i98t/G1+dzHkkSivs3qi
	 IMpdmukjSQ4Pg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 3BD92240069E; Thu, 24 Dec 2026 10:21:09 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222459] xhci_hcd: AMD Raphael/Granite Ridge xHCI [1022:15b7]
 dies on S3 resume after AMD-Vi IO_PAGE_FAULT (regression in 7.3)
Date: Thu, 24 Dec 2026 10:21:09 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: aros@gmx.com
X-Bugzilla-Status: NEEDINFO
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cf_regression component assigned_to version
 product bug_status
Message-ID: <bug-222459-208809-nUuYwNFr1Y@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222459-208809@https.bugzilla.kernel.org/>
References: <bug-222459-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222459

Artem S. Tashkinov (aros@gmx.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
         Regression|No                          |Yes
          Component|Kernel                      |USB
           Assignee|linux-kernel@kernel-bugs.ke |drivers_usb@kernel-bugs.ker
                   |rnel.org                    |nel.org
            Version|unspecified                 |2.5
            Product|Linux                       |Drivers
             Status|NEW                         |NEEDINFO

--- Comment #3 from Artem S. Tashkinov (aros@gmx.com) ---
Please bisect:

https://docs.kernel.org/admin-guide/bug-bisect.html

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
