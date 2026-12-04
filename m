Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376621;
	b=Ys/Ly6roN7lMP4fbKnpTYAUPjj7PcOEhvLO8C6UKulrZ2rMZKcZPVW1HFKJL9ECUjWQG
	 w2ZI65Ds/QNpGzbgcYzRSsuXNkwk6KRxTTFcZb8Qy4D0d5/l+KJReUwyUvzFMOrklOirP
	 fGwpGDU/f0neeO3BrL7ZkQJDDNT/A1dbWriR6SDbb4tsvWqtfWYVtcoO7YZHcVTle+iBo
	 K+u5ZrKxg2/xnCpZkdeGQxZhUS9IHCGpXQ9v6d22vR5ScTCrMK0FQR1o/n0+mIbwZ9Aok
	 SNAldKRdON5sq7s051yp+ML68nyCtA//phw+rOLpMjQIOEvw8sJij+cxqIatWJZ8KpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376621;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=4M9UxlWHtRzdNpkDvyshulIJrUsuZOab0xcpnf9RXt0=;
	b=fmfDT7lR3OBpXKrN9SR6eU87JqbbItX3Of9XpJFlQqKbahcK8vBZlVuzKRJtGXPPI/MP
	 Hy/KQvV2CdT7feAcTNi2HSmc5/TSBkbNtbbOkpHqTt2U4S3epTbiARvdMZj13D+AIAHGq
	 t1u+Dr1CX+4vKd6V00t+bk1UiQhYo8TXJ2gWxjArQE8e4awBKKH1trTyyGyqzQgwBYXw6
	 82CYf7c4c+KJsfGk4qyGJ1gmgXBYFYQnENY/fZDtA/REmZu2Ch5+ElsGN+cSOExFhKQFY
	 fzd54ZLrCWNogtyAx1PYzK0sAO+aTAo9/Yu0lJWwsj0CXTi0oSGCtB7jeYd9DPQt0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AINh9ADB;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A45606A332;
	Fri,  4 Dec 2026 09:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A45606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AINh9ADB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4M
	9UxlWHtRzdNpkDvyshulIJrUsuZOab0xcpnf9RXt0=; b=AINh9ADB8x5vCq7zJ1
	Mp5LuFuUonzQyrC7VDPEA9ieSEtOAUNeeLKwyvU53unMsYtilX3KUzlDlkAE8RMN
	feIWKlffAGtGx4mrr9EE9T81UPR7oFoBOOkN3qZlxUxub34ABuRYHUctmX4U2FLu
	YT72nGVhlZ4cY5uRccWZ2iuU8=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3pyYQiBJr353XJw--.17915S2;
	Fri, 04 Dec 2026 17:29:52 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Freimut Diener <freimut.diener@posteo.de>
Subject: Re: [PATCH v3] usb: phy: generic: request the vbus supply only when it is described
Date: Fri,  4 Dec 2026 17:29:38 +0800
Message-ID: <20261204092938.733454-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120440-partition-darn-c75d@gregkh>
References: <2026120440-partition-darn-c75d@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgD3pyYQiBJr353XJw--.17915S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUjOzVDUUUU
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RGFuWsSiBHKDQAA3n

Hi Greg,

You are right, sorry -- Fixes: only records the commit that introduced the
problem; stable needs Cc: stable (or AUTOSEL).  v2/v3 did not add Cc: stable
either, so my sentence was wrong on both counts.

Nothing needs to change: please keep dfece7fda33d as it is, no need to drop
and resend.  The only thing lost is Freimut's Tested-by, and that is not
worth a respin.

Thanks,
Yang

