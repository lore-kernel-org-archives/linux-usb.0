Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245857;
	b=ABeJj9RuhM4a8DhdqaWuiHfrmbhMpfPiU5UcM854aWFFCNuOrES7O6gj21KQhnYAnRhA
	 0tGSZrOLGmZIyZD7+M9WwfFGLnfWJLB5Wnp/P3iObTJR1QHKfs/pR8O6wGqkZV8OrBKq6
	 mRnzXQl7dO+Z+xcyAg7j1ZLk+5g+43nS6rMqIaladKrMS8eglJ2oH250lQiVa/A0/P810
	 l3u1rOuIv/VeR1pEbWh+3kjb9T5oWiMaGwwGurJUYMa8IJVdzj7SvWrtapXDL1QP2T6RQ
	 urNtDPrtZnzm1Dr4gMxnIGuN08F6PcJNV5QgBQXYy4xLxs+OOxpPrmeeH+HqnL3CkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=n39E9kfJjTAafYrDVPjub0glSsCpDlK0aQghjUpqsZo=;
	b=gbwyxwIaZc79JEyTBf6fdeVsboahqZEBap/PxLTCiocD6RPCdjtKI7N/9Wj7d/sV3e4B
	 8tTIE3wdR3ru54pgeOcTm1E01NkvLP0oZGnJkYzLXzb4w4mrnZPAhV20duXS2E4fn38bF
	 P3HqeitTQyaX7xBwD4MK2nn9IuSOsBZV+BLcVQStmjGBSqjEOpm02szlVI7sMgTI0dJJi
	 6Ou2tsho4khBaApBsVKva+8ItUQ9hj0qXuxLwZjHwbhC6KjzHIAif7EeLNvd/fyaxypAz
	 9Pvo2CdiMeIA4TIqHBohtzwdavmLcl14NJtIPdY3ti010in+2BssfMeVh+c+x5gUVMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lve0c3LY;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32090606A31F
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 00:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32090606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lve0c3LY
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab8092b33so5979073eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 16:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245856; x=1798850656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n39E9kfJjTAafYrDVPjub0glSsCpDlK0aQghjUpqsZo=;
        b=Lve0c3LYS9cpfvd7CxDAHc3ptSpAMez0gCtGzxumI2QeVX1883UrhnKqF1cqC4ztRJ
         odL4WnGiN+0LtQor+9XAaNfdBE4ev/Tlu8Y76wKrVDRM4CWKCzXgtBzd2afFGh9R13Me
         2rZmNe8JzZCOU8I+hB7/DlCPFY3016fw35t/7Bj7CDYSCKox+itb1bZvjN9q/wta+AiD
         q1LvycFbzbL3MQkvohZp7CW19CGpwwAKBupj4o7Wnf4GArWxP+Dq/YvJo/X05Cew7U9B
         9vCVsDc5HtuhoW95eLQM1cb1RgQKTG4fYH41VNDY+4Zh75wI051aKbUpHVnzI0cOk13W
         2MJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245856; x=1798850656;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n39E9kfJjTAafYrDVPjub0glSsCpDlK0aQghjUpqsZo=;
        b=jWNCKZ1yRbPSNFpfLzZJBtmOaF2i5tVpxq4Oht/SxuXZ6AYGUFEapFA81FA9Lcyxze
         W+6Ub6xmXpuNf95iSLksdrND7XBiz+LlqjWiYm+z32xePa5YnaqYeU+1kD5C/+qlX5eb
         3Yo9LMNgXprXMmA48PUVbH7GHMNmlMXh/AW/VsuiO9mS2iBduBlTSBPG3n9WunXTLO31
         yxbKu96V1y4+GnwmbNYO7NFHNfeSiQZV5fY89eSolb4H+JWnR9+//jYMtokmIS7Sog6y
         dypJIpnD9nDT8DSF3GnUmwKhSY9Emt+q4GNBy6Bv/+8ETeeMfVq5mTZ30bLDDi1Rkc8K
         EPKA==
X-Gm-Message-State: AB4q+uHQ7033eBi3h9re/LiPxBB84vjBxre0LeOG67HQeMDIXSJmLG3l
	0UYL1uegdiD0Ms5h3mpRc/jcwij8bZGG1oOW5JZ+tSQRgNIBLwIuLUY=
X-Gm-Gg: AZFdTZcgtHy4RRC0rYFjrhz6p/HWQmWP/b4Qjy2V5asl/Il/Ja/FLffHrf5blKqx44b
	VA546FYPnUk4mt4ZP0YDml48bjuHRj48No6BsxPtiOKBhhkzZRVML8sIcWfORrKp8BUs355ofW5
	vIS7WshWHggB6e0n2bRXXWybvt51QMJ0tAbVHB7xcP+wW5aa+fZUucFNeSL/c9Ij+SwN8DJDBW7
	MefqkPjYLWfNjipihoGHjfEcB1EITC9Rhyzxen52WOESAMee3hfbsall5lR0tyAt6lTpQXvpIBU
	BjlPEMEB/ZXwj+LJph/Cp4v9FEXUGhTO8Y/4Bh0gHxPNh10Cf0gk5cBKD76MxBx5AnMC9ywZUKg
	k7FRgY5Fh+XEOpxS7vK7qwUIpkT/7WW6CE1aFoU/PIQznxSTwnWCIImoH5DZohO6P0oBrXf+eZh
	NXmBJ2jgIOUSbYHvr/4d3kpc08jLM+O2w09NB08LsEQegUCfWEHFTi4bLEQVqQY3+jNrQtnzCMi
	O9QX1J/rtvkH7DCgtVExd+6rbM7maxPy8hR0/BsEHXJNhXwGtitrVccvjQ0Mx9YuW8u9l+ruR70
	xWhm4TKtDFH/F26QMenMJMMuHFpN+vyw7vNX1NxCJVY4Bw==
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr16260657eec.27.1798245856160;
        Fri, 25 Dec 2026 16:44:16 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm1764383eec.19.2026.12.25.16.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:44:15 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: f_printer: return the request to the free list on disable
Date: Sat, 26 Dec 2026 02:44:14 +0200
Message-ID: <1798245854.9348-1-zeroxjacks@gmail.com>
In-Reply-To: <sashiko-outbox-287452@kernel.org>
References: <20261224144037.1312-1-zeroxjacks@gmail.com> <sashiko-outbox-287452@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A four-patch series supersedes this patch: usb: gadget: f_printer: fix
the requests lost when the interface goes away.

Its first patch carries the same requeue.  Two things in it are not in
this patch: the wake of tx_wait after the requeue, and a teardown that
takes lock_printer_io and splices the lists out under dev->lock before
it frees them.

Both come from the review of this patch.  The High is why the teardown
changed, and Rohith's follow-up, which says his Tested-by does not cover
that interleaving, is why it is not deferred to a later change.

This patch should not be merged on its own.

Ibrahim Zein

