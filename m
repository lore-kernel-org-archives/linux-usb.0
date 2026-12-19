Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713128;
	b=TUJi23qko424w8YnTmc0pYbvgVlNr757T8lGry4mOKnWBIKKgaZl1xnqLHPYHdlfrDO3
	 MI49dJO87mcKTdNOcNtiT1L6S5xSQu8GAwt+vXNhOWqSLTXqmAzHyiuxjL+ebTXgp+gws
	 6bd06SWyEOIKQA/rWtJcFVtPHtRlzAOzdJ3OWCd6jPeCop99Yt+KA9oVt26BSBQqvyHmS
	 yR4LkbqyH8wsGvBtMMqKD+8vYP7Q6fiDOaXzFkJOPzdWzcaZv18/H/pZ5jH+unIOTphS8
	 xvWikC2yznD9cASIruRTZZab2/DaEL3GHeL67hFCBs8vTPkRTOVISl75O0bLdXtUPmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713128;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=8BhWqjvDZcxOHrRvGl6F98RSPdnnjMNGdujOHdwNpC4=;
	b=hZEIYOSSr1WLwppkmTuCBXYNKjUUX4qJZFIwgFoY2Np7/U7ZAGqxoiMozKha7+/WGS+o
	 xP4rrfqAvQJmWugokI6zz9zP+KNC3K1nBdzz0JHNC6JfRDeALG4kTfPKAjMUXQHJzkQ6v
	 rCVhbtPIR7tBiE6xiMSXJub16Ws/oU4QSkN4BwlK1pvT5Tj9R0azOMYvMlDsaJ/9RoUAQ
	 f6zx0Z3CEypocFOVRJkxuh18lvVnpUSLqDMOWmeTUBcI/Ti63vTnhQxAgLJfOk5PlOYnv
	 ih24zP3VL6MlrEM/Wn7izkOL1s01K1BGmE5wnSIAlVBPz0cbcBW0yaOfqS29gEB03Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="im3Yt/oj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CAD606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 20:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im3Yt/oj
Received: by smtp.kernel.org (Postfix) with ESMTPS id A08BF1F000D9
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 20:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713128;
	bh=8BhWqjvDZcxOHrRvGl6F98RSPdnnjMNGdujOHdwNpC4=;
	h=From:To:Subject:Date;
	b=im3Yt/ojrF86Ouvvr/aLKfs1Zb2XmyiX81CRFTr+Bf0w29X1LSt2o165eB/dYBmlL
	 ickjqljBiFqimK5wCEP9siAwzXPIuyWGRT63UlXKwgLPZoAQPDqQpg73GIacQlMRFY
	 XjBhE3SqGAN46qlbr4cob3ORJMADPd1vzDaU+EnW/0F2o9fuRUaWC5nXmbOHhLaiUy
	 vyTbW0OXsDuZkT6kibGzPlGP5oqtoGvkQpCp2zgX7CzumS16JbukumusTgxtnYsAaH
	 cvGViL7/D9gfEq1KyiuMK9fywxJliXQMB+FoZJOPFHKZtCVqv6+KGAlbDq9x8cHgbE
	 z9DhRHCv2H4VA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 93539240069E; Sat, 19 Dec 2026 20:45:28 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222453] New: Mbox2 firmware 1.40 not recognized in kernel
 6.8.0-101 with Linux Mint 22.3
Date: Sat, 19 Dec 2026 20:45:28 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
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
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression attachments.created
Message-ID: <bug-222453-208809@https.bugzilla.kernel.org/>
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

            Bug ID: 222453
           Summary: Mbox2 firmware 1.40 not recognized in kernel 6.8.0-101
                    with Linux Mint 22.3
           Product: Drivers
           Version: 2.5
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: USB
          Assignee: drivers_usb@kernel-bugs.kernel.org
          Reporter: sa7cnd@pk2.se
        Regression: No

Created attachment 311798
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311798&action=3Dedit
Mbox2 USB audio on Linux Mint 22.3

A workaround is shown at the end of attachment.

Title:=20
"snd-usb-audio: Digidesign Mbox 2 (0dba:3000) card registered without PCM/M=
IDI
devices, delayed_register=3D0dba3000:0 works around"

Kernel version=20
Linux xxx 6.8.0-101-generic #101-Ubuntu SMP PREEMPT_DYNAMIC Mon Feb  9 10:1=
5:05
UTC 2026 x86_64 x86_64 x86_64 GNU/Linux

Distro: Linux Mint 22.3

For details (dmesg etc), see attachment text file.

Regards,
Poul

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
