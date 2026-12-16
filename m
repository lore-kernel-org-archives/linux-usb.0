Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435424;
	b=EGgG8mYBueT2fGAq+nGXN8pb2rizz6jrdwjoDVZgzDLc5EgHpmuW1p6BNRfVWYMVkc3F
	 qHNKVvk7Dk4byIxxk6Apz5yl20hdtuNe2EaXrjXqh4FUWkoJv/Nw8Nj6M2WMiMW1CY9WM
	 svrB/IHL8SXOoKX8zNZ9OkV7MXsCLvnW7W9pzMmvLu5Lxuvu2tVdr5Bezl6Wggvy0Q3wQ
	 4WRCEGqR67qb8ujFB+NKqBKLkeCL9atZyUrke5Pi+A2Chr7Z6/w9NVazucB/QUveiaIV4
	 lLtE1h317HrTRIIx+ek/F+jvZsZcgGBbILXbLtbDo7J/ZU4OpFBaMPP5OzlfUURPOSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435424;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date:X-OQ-MSGID;
	bh=kYb6UAvQXjXcokbsOJf3tTNMz/ijfVZDcVLfu0mFmgQ=;
	b=nw1uKUAa+DTZ9MYFWf5x6j+vn3YqAs6XllfF7JwU6QfdcvwZZWtZOhtksLGM3yhimOq6
	 GvdRUYhaaNKLx6yvSv6/329OlJr23Z34qoNbIWXwe2RcHs1eEs0Q4gaowcO3FE9T1naRL
	 2XZ/jivLEvHqcxBBtcHcSYR/IAut1M+1wnjTYELwa0B6HposGKw9jt5U+QJRn9cu22S4j
	 6IxkBa2TdoQZQttlzcppEwNSQZ/MceYeTiQ2GMdNcLKQgHjTZXsUPkz6jTa4w8ZPQFYOt
	 dwg7G+CQLjwgDPYzdvPI30kAnG9/73TRwwT2iUyqj2MQ9IxrO5KUd2Kukc6HCoZs1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="a4sLr/qp";
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFA2606A32D;
	Wed, 16 Dec 2026 15:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FFA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=a4sLr/qp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797435419; bh=kYb6UAvQXjXcokbsOJf3tTNMz/ijfVZDcVLfu0mFmgQ=;
	h=From:To:Cc:Subject:Date;
	b=a4sLr/qpQWXFyDcmEjTnRg0R9QezIK4l9MJ7NdUTOGDDo/uSckNkxXKFxepWgeEW9
	 +1WrsEeCEhbIQy4avdy5EZIBe9URXyondFXm08vxuSq+C1qfGcvIUYLlMMQeHjITVI
	 gPjz6YTb26kBFlijGlekoyFL6lgdR9rZxgmDpt2k=
Received: from [127.0.0.2] ([58.247.23.192])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 9390AABE; Wed, 16 Dec 2026 23:36:57 +0800
X-QQ-mid: xmsmtpt1797435417tsyriwxc2
Message-ID: <tencent_B99B5439BBCD2BA5DC4A3D23FDB420D09C07@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XMTLcb0ekH8o29824ttPAEWsrQMXoVg3dm9sWhK0RYADW/3ApLI
	 xV5K3ji7Pt/GbF6d9HAHk/ABgyfgaXij7zk46ax28ylGE/HNXfAGuF/bS0N+5Xerghlp8Tizh2zD
	 251+0lLyeZruATyznCzIBn5/Pw/Y9jehx73tcJMtQ+adkBfzPaU/bF7EZxETCkb7Oa4qceGACFxo
	 QY1sp0rdkKp69nThL9sCIUXHamq2M0kiro7Mzff94l6uvFs2XuVf6SYxPqMoYzKY9JIaLDTYjK8h
	 b5/3l+4MVnkecgKZvd5osdzaiN8vJFUkCVeFzvPl9f1CP/X8jRVdVCVMfToWFyAhvCIMSDd9RMPs
	 mSl92dYsdOGv+FZcvsmzvkOg5VAsy52txUliOr+xLBOQZGfyPlBrzprdRbUs8DkjeugRZiLz36mY
	 m1K1URkOzZL26U4haWPUCwaf1IRkj8zBwHcPTU8Dj6oknRLf11HXF1mHUOGmsePzuhTcKQPD5bSX
	 H7NQn/NoVvJ8viKEy3MLCSjVSvznpheCrxlMM2at6OSTy7pmdEiyz62m1G0UNI43pz7nSnrZinZA
	 PPb4wrwczzDEd0nCnisWWENxbAyQHNEfHJkiYESh+PihE+48kstInbgXYN2EWjLqbFrYuHE9obWt
	 D7uvXYz7rIgybBbxOq/GUUEzldr425x4CfsaMnXKeNGWyhBlUASGpHW4AXDfEG5JCLe4rFT7fFzE
	 y36lxLdCbZwTf/GpESkZCcKThBTzOwDXqiM9CTLsVkAv/Jr2tvYUeA1+2aKOlmYJDE23/nHo7e7J
	 3zUQWDR/A/8ml4G66rX9IXt6TX6PKUblkqrOxiJ3H05LF9tgD2k/Jjo9Bi7/U5IQHey1NfKc5Rjy
	 tQMFMKHjOyTalqoexp7edvuSe13AliU5YdRyAFbtktesqfN46SctjDdGYYpb+E1zm1UBH/2vXBnj
	 rBFYCzApcj6J0DWBe2SgIcYtbjw6DLca3NfGQVVB9a/V/v4VpwRMlErzazXZ6StCdqItJDvR0RKP
	 lB5UNsWVp9K+nVXz+W7o/Y334E0DNDtA7jYcwgpRdQu0dPlBAue5UWkkuey1wj/JYLgMAisg==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Mingxuan Guo <gmx472@qq.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: [RFC PATCH] usb: typec: ucsi: Reconcile partner state with CONNECTED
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
Date: Wed, 16 Dec 2026 23:36:56 +0800
X-OQ-MSGID: <179743541688.3392321.11346198661302667951@qq.com>

After resume, a Xiaomi Pad 6 Pro (SM8475) was charging but
/sys/class/typec/port0-partner was missing.
GET_CONNECTOR_STATUS reported CONNECTED with a change mask of
0x0a44. CONNECT_CHANGE (bit 14) was clear.

Without that bit, ucsi_handle_connector_change() skips partner
registration. The delayed connection check cannot recover this
case either because ucsi_partner_task() skips ports with no partner.

Run the existing connect or disconnect path when CONNECTED disagrees
with the presence of con->partner. Keep handling explicit connection
changes even when the two already agree.

Signed-off-by: Mingxuan Guo <gmx472@qq.com>
---
I plugged in the charger during a suspend/resume cycle on a
7.4-rc7-based kernel using ucsi_glink. In our downstream tree,
connector work runs on a freezable workqueue. The trace shows
the worker reading port status after resume.

    GET_CONNECTOR_STATUS -> OK (err=0)
    port0 status: change=0a44, opmode=3, connected=1, sourcing=0

I replayed 16 combinations of partner presence, CONNECTED and change
mask against the 7.4-rc7 worker with mocked dependencies. With just
this patch, state mismatches fell from four to zero. I haven't
retested physical cable insertion or removal with this patch alone.

One consequence showed up when I made partner registration fail.
An unrelated status notification triggered another attempt. Is
that retry desirable, or should we distinguish a missed attach
from a failed registration?

 drivers/usb/typec/ucsi/ucsi.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index c605501..a9e8715 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1492,7 +1492,13 @@ static void ucsi_handle_connector_change(struct work_struct *work)
 			complete(&con->complete);
 	}
 
-	if (change & UCSI_CONSTAT_CONNECT_CHANGE) {
+	/*
+	 * The PPM may report a connected port without setting
+	 * CONNECT_CHANGE. Reconcile the partner state with the
+	 * current connection status in that case.
+	 */
+	if ((change & UCSI_CONSTAT_CONNECT_CHANGE) ||
+	    !!con->partner != UCSI_CONSTAT(con, CONNECTED)) {
 		typec_set_pwr_role(con->port, role);
 		ucsi_port_psy_changed(con);
 		ucsi_partner_change(con);

