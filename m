Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680929;
	b=SXETX3LZon2eDRCB1C3Cbdd8xmiGbwGy+29d1YVSkmePKYsJERBb5yV2pqg7KKYEXrQq
	 cDQ9XIPNM8TNfo5zXA/g4DDYSOjmp53jTH//ltHvRxNpjQSpyCLSQ/sgyWEW43PX7Ucj9
	 nJi4ZB8N739m2bY7mqV6A/K3jJpiKrxWR+iHprJ8b5mGJRA/z/G6pNQj7dqOQDeen+1QG
	 yKsTphxdC0Zqh+r27pRjHwrhes2Edi4wsEeK+Jeqi1K1nQksXcLV1x9zu0EkofXk0xyF0
	 tmHgQBv4Kh7h2zmuJS++WzQTASeKRK6iDfIpttogmnLavXxmHd3R2nA3T/vjnWmy/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lpe+dfagStVXo0CD8j02PsQ/vJicTC1EXeNw6KE03Uc=;
	b=3zUHO8kP/gjZbNF7Ctrvl2/xMKyrshAVLDJbN531Yn3ryOu5zk9r8BaZACnup0xlM8m0
	 U5dAXq0jDNpYIldRxY9ifvk+hMJRadiTc4Z7wEYdzAmPa7TLY5lMZD/yMUGvzDeBWJVST
	 /vpRrtQPP51u7Gx6rzB5yybjkaRlM7TR6RSyaaPmUMuN4HpYzSsesA7mF5tHDecx3nvPn
	 n99cYujIgajhMUSFNkdIld2wNEelAbFI6NlHJ5M9XyctGbvdoFPP0gxTc6dzASAW5WWo4
	 OTb0ZfINTX9qJY73zuKHu3eFUxY/eM73zbtn780Kf+nM0qGPPFWmcs83wj1V8JxiNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGxeneOO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11EC606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 22:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGxeneOO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C441F0093B;
	Mon,  7 Dec 2026 22:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680928;
	bh=lpe+dfagStVXo0CD8j02PsQ/vJicTC1EXeNw6KE03Uc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IGxeneOOTu1gfsnLAUSW40WQU+NYTQatqyoPR5i6y0XWY5WNPB6ruriS5oMUdxcRc
	 fLFcTDotKfH6XjOr0jNIzRcAmKEYVCXmU7xvJY7FRKCdz066cDJQTQyRbLI8Plof2K
	 tTeWhOg3Nhc8Ax/iWMkUBWRnTF78oCFO01eTcZzk9DLJ6/AxZe/lVjsa3kn35cWdBK
	 0hE2z4J4uERLtwsqndCqXg39Gyaqvn8Q+sO6Gu+bqvZCXG2UqsZcPC/3ICT1DEA8a9
	 RVOcDxEoAlqSfgr2CQDCz9k1p2yL6p9wf39/smcpy5yUfGYG1MTrH24EJop8Lf3azS
	 IGns/QLbh7X6g==
Message-ID: <sashiko-outbox-255230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: Add description for skip-phy-init property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
References: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:02:08 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: commit message misdescribes struct dwc3 kernel-doc
  update
--

commit 8bec8aeb291f00dda0f8edfacf0ba77f964f227e
Author: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

> usb: dwc3: Add description for skip-phy-init property
>
> Commit [1] introduced skip_phy_init property but missed adding description
> for the same. Document the property.
>
> [1]: https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31=
a5a39@oss.qualcomm.com/
>
> Fixes: faa15cd73bf1 ("usb: dwc3: qcom: Add support to skip phy management=
 by USB core")
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

[Severity: Low]
Should the commit message be updated to describe the struct dwc3 kernel-doc
change rather than a skip-phy-init property?

This patch documents the skip_phy_init bitfield in struct dwc3 in
drivers/usb/dwc3/core.h, not a devicetree or software property (the xHCI
software property is xhci-skip-phy-init-quirk, and
struct dwc3_properties.skip_phy_init was already documented).

Also, instead of referring to the introducing patch via a lore URL
(Commit [1]), the body can cite commit faa15cd73bf1 ("usb: dwc3: qcom: Add
support to skip phy management by USB core") directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-kernel=
-doc-v1-1-01f96697ef63@oss.qualcomm.com?part=3D1
