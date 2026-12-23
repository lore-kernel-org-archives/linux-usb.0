Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008219;
	b=IqUtwysCFyxOKmcYmBxrNBJWDXikSBwIpDu5QXMsvnLa/yiXk401/IsfSQ1LqGjLZofa
	 zNfW9EJ2//+bfiS8r6ht6pftgulV7lEY9oe3PxW/+9OpDMJ7GIQTAbPJuqAgXl9xXaQU3
	 I9W7si1kV/WFkCbxGLSAroZQ6DGbXZIx5yUayxMsUvp8nLrvBeJBgULEgmLcbmqIZrc/H
	 oVAulN14trGexAAMRNTQVHE4pEyl8pLiixZm/KZRhGfY/DlfPLAstPeDrooMDjtMfqDTQ
	 24hz4DlApYlYkgP32dIhrdj8DpWvExRL8fj2Be8EMB9+PMoAsUC+2yb0h4jvqfCgd7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008219;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=NVgYErfmuZpoe5laStta4bM3rlKm/QVfUs22ajqAA1c=;
	b=SrH12Y4WpNZv5TkBrop6O/vojLGgDnn9gKbES3tYLNkV48DMNZkXnmi63ox9J+e1/roD
	 D6EFZ3I8+VD+E3RkaAtIrEBON9nMPPBshtfnwbHrsF+cMZDOYCjb747ukvzqCnGgLoIze
	 UC5OFdzXngIIB1XdNcgw8w+dOfuQwb+x83KAoztVXm3NnbNCBQovlcJ4wom2oxN8kwQ0h
	 47Y/ppjvTooBw+eZWFLyQJKTnsIrB9si5F30tHBPSpENveQEb++K+T2c3FcGzK5Kjr+CF
	 q+M0wzinkp4GAkiO2O9+Vo1MKg4ifrBRzhs6q5h6kb3deOxqt2bWNDlRTBRJ1xudfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9cHtFvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2396C606A334
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 06:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9cHtFvS
Received: by smtp.kernel.org (Postfix) with ESMTPS id 8F66D1F000DD
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 06:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008218;
	bh=NVgYErfmuZpoe5laStta4bM3rlKm/QVfUs22ajqAA1c=;
	h=From:To:Subject:Date;
	b=c9cHtFvSC2cSXAbRSF/cpYRphLyGE9SHHiF/WABfpQZkic4si6zSuKTaZmq5VqLf5
	 JEaxR40SF1REowpv6mzz79HYHoYuSzRwA72hFm0CwXWs//ALsiKEJeP43VH9UhkGsi
	 EnZrlDk7kypMF1/dHOo0zqBoORGlnPpcb9UCq2v7+1uH1epS+fYKUv/0MBe636e0sJ
	 x7XRjl+bMSavtX9X3UCG00H+XntP28uAtkptTL7MiJDPxBo24jan1iyLUzVTkZzZED
	 yrap5IGPeyST7zwGGlwKqZvu2leVspc1FjKSxvTbXvpJJOxIP0jW9FAcsra5XXubkb
	 ApOcvsEkrYE4A==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 84CFD240069E; Wed, 23 Dec 2026 06:43:38 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-usb@vger.kernel.org
Subject: [Bug 222465] New: thunderbolt: AMD Rembrandt NHI flags every USB4NET
 frame with CRC error
Date: Wed, 23 Dec 2026 06:43:38 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: USB
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: thelocken@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_usb@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version
 cf_kernel_version rep_platform op_sys bug_status bug_severity priority
 component assigned_to reporter cf_regression attachments.created
Message-ID: <bug-222465-208809@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222465

            Bug ID: 222465
           Summary: thunderbolt: AMD Rembrandt NHI flags every USB4NET
                    frame with CRC error
           Product: Drivers
           Version: 2.5
    Kernel Version: 7.0.14-30-pve (also reproduced on 6.17.13-21-pve)
          Hardware: AMD
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: USB
          Assignee: drivers_usb@kernel-bugs.kernel.org
          Reporter: thelocken@gmail.com
        Regression: No

Created attachment 311831
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311831&action=3Dedit
Combined log files

Host-to-host networking over USB4 doesn't work when one end is an AMD
Rembrandt NHI (1022:162e/162f, Ryzen 7 PRO 6850U in a GMKtec M7 Ultra).

Link comes up at 2x20G, XDomain/login complete, thunderbolt0 is UP, but
every received frame has RING_DESC_CRC_ERROR set and gets dropped in
tbnet_check_frame(). rx_crc_errors on each side matches the peer's
tx_packets exactly; rx_packets stays 0.

Fails whenever Rembrandt is on the link with Linux on either end:

```
Rembrandt (Linux)   <-> Strix Halo (Linux):  fail
Rembrandt (Linux)   <-> ASM4242 (Windows):   fail
Rembrandt (Linux)   <-> MacBook M3:          fail
Rembrandt (Windows) <-> Strix Halo (Linux):  fail
Rembrandt (Windows) <-> ASM4242 (Windows):   works
Strix Halo (Linux)  <-> ASM4242 (Windows):   works
```

The payload is fine: with tbnet_check_frame() patched to not drop
CRC-flagged frames (on the Strix Halo side, Rembrandt peer on Windows),
33/33 frames were flagged, yet normal and 8000-byte pings all succeeded
with no other errors.

No change with: e2e on/off, clx=3D0, host_reset=3D0, offloads off, MTU
1280/9000, IOMMU identity, both NHIs, 3 cables, 2 BIOS versions.
Kernels 7.0.14 and 6.17.13 (Proxmox).

Logs attached. Happy to test patches.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
