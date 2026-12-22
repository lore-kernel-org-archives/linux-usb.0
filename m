Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932727;
	b=M1L1URgJ9N+ienW/OvFjV1mhyhHWPnI61gnq1Ns4K1zw8FjizC3nHjFekWWhHRbGHNSj
	 zFFui/J+LNQsK/UCc0Z3S9muS9IIocxY0cedLcJqkVLY4RlGKJu+nBGVFyI9BVmHvRnPQ
	 ZtQm8kAOH/u86kvPj1EY2iQG8QUeXwW7jRbtFrYLoPJtqoz2mOAdt0Nk5MvnzS8JBw2Lp
	 okPO5KDbWX4n464RjTINY6wTGR913NPd4ZZSUMYi+njS9TPN5Hjsh4lDfw3tx+maq/ZcG
	 WzQgTqLUz/o2xRk5UqXoe80PGfwJQcS93y6kw7E3LBvXR+4mwgG2o7SJfuyAC7oxnLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932727;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=CJ4BnPlA+N3jfW7sb0v/Y+aekzKuSRr1DdZ1IrmC1ms=;
	b=0QcXlRdMr9cDn/DaokFColhLYkHUKGrFgHLnvlQ1CqHxf7c47OoSa7xkqHSvw69y1MPs
	 nf9klvtv1+1YhMiHHHA+8jplGSn/MXwgcHGweVGuWU9R/yPalZiHam7OwVnqkbf9s46I3
	 kJ2aCHq8Dk0KsIH7LAsKs1Bt3DLR9jCn1HTEG/SnuZwPQF3Qzml0OatkUmFzu/NweZ8B4
	 2v1s+DvF71Ni7mNSec1rL0ItA8dBL1Phsn3fTlAyy6Mh4U07jvnnPsQba+463JaRs8c3k
	 1MYZ3LGqASZX0WX8plo9tpNze+/UcMBKj5hBXy2rldxTOiUZ3tTRyMzFX/pgf1UveKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=F0FxDwXD;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5469C606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5469C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=F0FxDwXD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797932691;
	bh=CJ4BnPlA+N3jfW7sb0v/Y+aekzKuSRr1DdZ1IrmC1ms=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=F0FxDwXDB8cQaB94okTRleA1QMCcS4M1k60ffOrHe7faR2ofyyuxdWMf5KpJq6C/G
	 /gSiZdGodsT/a6BQLGB5h7SJkWr/cAHzNVVZI2nKaK5FAAiVPhzOlg8vp+3GJUAvkQ
	 a6ROVWS0BCoPvsGzIjR/jMn2tI5+CjCTqWe97Ogw=
X-QQ-mid: esmtpsz21t1797932674t81c75133
X-QQ-Originating-IP: eu/ZK7V70Jd06EIKoopUaWQD9yueYkhXPCguerFZFNU=
Received: from PEN202512010004 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 17:44:32 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 15972045327126264955
EX-QQ-RecipientCnt: 6
From: raoxu <raoxu@uniontech.com>
To: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	raoxu@uniontech.com,
	kernel test robot <lkp@intel.com>,
	Julia Lawall <julia.lawall@inria.fr>
Subject: [PATCH] usb: typec: hd3ss3220: use str_enable_disable() for VBUS errors
Date: Tue, 22 Dec 2026 17:44:27 +0800
Message-ID: <D64E6507FFFB093B+20261222094427.1937608-1-raoxu@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OX/+6nY/vs4TezVuy2SRqWQ9tPB8IDz9oJQNLXbClX1z+3M5y5icGgYC
	6N90m28Rx1mczoO5vJN0jZx1dWyyFUklT0ragRuD3x2H34lhPv93yYf19zwrAnnCvuln19z
	TwhNp0r1tWE/r3KJq/wWNpmMvXTSFz2vHCU4l3unO+aAsmeKxFRO5kojOrW0CjhTQuBT+T0
	1IWdpqEQa/mxI/CgBzqsldJ9VJd7OPHro3bUe+splv/W/Thzq1L80u1xaM7NBI9H2qV6Lnj
	CV4QwHAd/a5B4Jo6JROk6eIPMyDpHZ+qe0lKJeLF9xXFSD2FK1ttqegHPNiDVMqsSvUWqJC
	97BU+3DrvD8bIiA+UZk7KBHZAGooz/Lj5rV0WYIgYjyTObSZmoIqbI85BaqjAcsJM7YJlzT
	hIWF2JQjrFapjXOybRXSKSd/jtmdTZ0Ez7U5/GajJ+78wzoNrIbmiRvgNp/lxhiYwc7Uc/A
	LIH0TjE9LRd2y47O0S0owyddE9D3a1F8xLyEpPDm4AK52w+cHXIpV8jPqEkCLGayFIuuxY+
	d19Sa1R3PwN+aE1YplGmcaPArGGlPhty9XgRn15ob5yigY6r71nhpWx347+eIBJwIpILBTp
	NyJqlIaOdwJVAgOXdRHnodwqHcHBCGdtqHpKTcbmUgOIy0VfLlvXeizHvCZTJdQOc1+TiPr
	A0GGX36zfIQhzvUcZh/qFS42w3bymkeWOKfBvLijDBFvsd4dh0q7OnlcyJCb1cc1UiEd6Et
	cCa0h5Qvevto3kyTrIxAAmQUD4CGrNJpiGgHxHqPdAywAwJEY2Z8SvGoTg6shKVHiv2Vxwy
	ZTTTrunsmrtvPY4o4gfq+dcHjPK7TDvWTz3ODR/8HfTUh233cLVAuCcQnmuM7fhzHvjg2KT
	mHqhff8nWAF0PqY+B8KlpQ4YHQy3TCxZFzDxfleF1hCvN+pvvxJxHlzkptsrFCCdMV7MX0d
	Yv9NqGOdRYZxSB44gzWfCrG6LRTTTq0Lg6nN96xNH0zDDH4l7SG0hweVi+QZ37R3Omh/dIJ
	VK1pWV+mHR73JkFgZtwnnpBzx1iH0BD3/k09m9+0lM+MMA53qy
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

From: Xu Rao <raoxu@uniontech.com>

Replace the open-coded ternary in the VBUS regulator error message
with str_enable_disable(), as used by other Type-C drivers. The helper
selects the same operation name for both values of on, so the log
output and regulator handling remain unchanged.

Suggested-by: kernel test robot <lkp@intel.com>
Suggested-by: Julia Lawall <julia.lawall@inria.fr>
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Link: https://lore.kernel.org/r/20261222095024.7YWZbugm-lkp@intel.com/
---
 drivers/usb/typec/hd3ss3220.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
index 60d6de9ba339..91d41d0e796f 100644
--- a/drivers/usb/typec/hd3ss3220.c
+++ b/drivers/usb/typec/hd3ss3220.c
@@ -17,6 +17,7 @@
 #include <linux/workqueue.h>
 #include <linux/gpio/consumer.h>
 #include <linux/regulator/consumer.h>
+#include <linux/string_choices.h>
 #include <linux/of_graph.h>

 #define HD3SS3220_REG_CN_STAT		0x08
@@ -222,7 +223,7 @@ static void hd3ss3220_regulator_control(struct hd3ss3220 *hd3ss3220, bool on)

 	if (ret) {
 		dev_err(hd3ss3220->dev,
-			"vbus regulator %s failed: %d\n", on ? "enable" : "disable", ret);
+			"vbus regulator %s failed: %d\n", str_enable_disable(on), ret);
 		return;
 	}

--
2.50.1

