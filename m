Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357305;
	b=dkrAvlUEA3cGdWvFQFH987YDPdTD23rNxSzxeTZXSSYCrYQW26JCb0S8ffE7BBIpeJaz
	 a88HPMYs5aLEreVLxXIteokszpsLeP3MlGrQ/aZQ1bODY8n2VD5UbKc+bSuUrZv4P0H1b
	 Y+sZfsB9yiDGKLHa0zy/j9a/SdcIh6F+6Am9v6KXexzR1ijD0exZDgMrPvpPuIV4Uag2V
	 ddBxr2JXCwsUA8FdxpLKKUewsmxVSk0k228of+nCv3qSk/JdHd5lzX7k1YSy171BHAJGD
	 R/mBu3GncteRQMzP2aUVpDQ40gZaJs5Z9bb/SGfiA/ipFKtTKMozPLJ2onucdpe6CtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357305;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=vGez/Kv8mV1nzxQ5UJgASQC1l2yoPB8BZw8vnRHGpJA=;
	b=1RLmgoyFrwlMVRP1zfhKvWqa/QhvwEMXNFHSCZz0bXQ1c8d8fvdUTXxUJYNrVsDndiZU
	 eoYih9KbmCNA5MtEuxdiEFLPAGMGmoVV9sF7AOyAuJhZrQ1WHoWc0Ce2Ip9iJp+5UO4KK
	 KMyd9U0hy5iFi9W5Hq91AARXvlWyTYJPv5IY6XqbUp7Lc7QwJIBGzB33kxE3OTz7AJn9T
	 accsWPv1aq3p4gTDaREAB3vJ4jh9V4M7u2b7djfVTbF/ZxLcc5RK1Lmhv3uWfEIY2Scxx
	 FBj38013KtevbBsycXj7x7KKAndtdEP/tRNMoZewoKdpEmiDPDZ8UO0Pw/hIOwOYAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gh8olQCu;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C030E606A322;
	Fri,  4 Dec 2026 04:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C030E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gh8olQCu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vG
	ez/Kv8mV1nzxQ5UJgASQC1l2yoPB8BZw8vnRHGpJA=; b=gh8olQCupEA1CGJ0tk
	xBJ6DbAmVGtKCF2IK0Ydq1oJjrx6E5SHIYVfIezDhnQ4HEFuyRaQf0n81wposGsl
	NZeuSjjuiIT5GKdsWtZjcidsj3dhrWVZq19Q6u1fH4cdTcE/axHrFslf5e/RGOLV
	STEM01qz1u+l+O7X3+TRpWqL4=
Received: from SYPC (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXlDuZPBJr+C+lJw--.10125S2;
	Fri, 04 Dec 2026 12:07:54 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Freimut Diener <freimut.diener@posteo.de>
Subject: Re: [PATCH v3] usb: phy: generic: request the vbus supply only when it is described
Date: Fri,  4 Dec 2026 12:07:40 +0800
Message-ID: <20261204040740.494080-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120233922.2691166-1-hsyysy@163.com>
References: <20261120233922.2691166-1-hsyysy@163.com>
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
X-CM-TRANSID:PigvCgDXlDuZPBJr+C+lJw--.10125S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUUuWLUUUUU
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hqUyGsSPJrDFQAA3h

Hi Greg,

I see this landed in usb-testing as dfece7fda33d ("usb: phy: generic:
request the vbus supply only when it is described").  Thanks!

One small thing: the applied commit carries the v1 body, so the Fixes: tag
and Freimut's Tested-by added in v2/v3 are missing.  The code is identical,
so it is metadata only, but without Fixes: it won't be considered for
stable.

If it is not too late to amend the commit message, could you add them?  If
usb-testing is already final, no problem at all.

Thanks,
Yang

