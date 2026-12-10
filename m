Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879871;
	b=EPV+9lHiozgvZeOR9V2pnNRfBDrK3HqWBCOqUGgngtY5rqA352dFNcw1uaXwUXYKaGAN
	 xReyaf4ukPf8MQMeu5En3WfDD9VEPxnwVngpRumTGsrhSV4XjSoHqI08SBFM7Tg0cSs6M
	 tr6IlLXeL5BID6s1OOUIem6Fae8lGOuJ0C0ptDTB/ljnvI249jhEeZvqjJyQyMaJhMr2e
	 HlDXS/bpimnYI9zobLfghy4p4FCVglqFLmuGs8JgblAqri+drYQoPIRmYq+FK9vZv4U6Y
	 MmQ9CZakVFVNB+6+rq38m1Ilf2AUmbWvNvBqaPXYBhcdv4z1FPEatT447XvDEh+q2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSw2btI9kKijDyj8VbSGPQW0lQFRZpM53xbi/7iRgmg=;
	b=YIfW2lNbuyzY0LJs6NXaayuRoUFdMJrBn4mPUKE4i2QUBY2MTbaGzdrg5+EE5Joa4QVS
	 pxit7xIKq4XxJUhDW40AQxGOvOvpTdmBZnGAUaAC9hBQiEUVG6r0FYOFQyBC3VKMiBptB
	 LaM5WNkFHsaae8nmnWGX+NqDZiRjpuo2ABCBGh//iJkyJytz6IethDeMSiMaASXz0qeqg
	 n9NwAbTkVTvO9tHh5fqLfnQYYtjy4TFEMSHP++EuAIxvNKGyT6nBp4s9CrRWaEi6fsKtr
	 DBPoIDZHWEe5DsN+CLrC9KafPp8Jyz75qC60+BDtmeayF6TJN98X2i9q3EtSfBrEF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H7EtSK/l";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1995F606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 05:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1995F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7EtSK/l
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b6b22be970so128782b3a.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 21:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796879870; x=1797484670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSw2btI9kKijDyj8VbSGPQW0lQFRZpM53xbi/7iRgmg=;
        b=H7EtSK/lcRfoiCNbiCe3rE4iItDutP2PxC2SRJQfEq50p6o2DhWk3dHy9oY7NF+4L3
         pLXWc/2mJKgOM8pN99SfrA7yGgPhJI4u2Eh0B9Noeke7FY6NCmMGUy4QVlBYwY4tN4xt
         MOTouyFQcGvGaRH3EVMk+3cvWg0sK6zUOUon6eBUlM9Yc9EhBYs5+zIMS1idRzVJbqe9
         cYxWqSmeck8qQgZb5iz9K01yKbQeRiUNhJMkvDnaWx/mXfdhry5FWTnFWesW+i85RdpE
         MO+uZsjAHxVJDcGfX/PanehO/tZ+Y+bNxYjxcPeo4SXBydzQCEvkpWNEGvYM0pyDXoli
         Hwtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879870; x=1797484670;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSw2btI9kKijDyj8VbSGPQW0lQFRZpM53xbi/7iRgmg=;
        b=E6UEhRZTv9UR3RVpBV7QJHZbttRMlgTdtjTPIKVIb2ldFUuPP3KVrZzfsBIDpnBHdQ
         mmd3/mfgsUFWhKI9HgiQ3jgvIMvox/SSAGgd+aEo4hAyTdDWVhrg5gZ4MmFjj5QGGsBZ
         LNPoBFgiX640pOL0VC1q+Z5kYru/Etej/6HVAcqSBppsw/R2IhfEwgnFARqcDCE96RGb
         MNNP9WKSrLdAal8tCG5KbDxXYYwjQgJ+G6vk6FRYtEoyLa9WboeaeTv9xsvkGbCE1gw2
         n3kfj9TX34leW2OIGR3z8AJz/sM5roYKNN63Zn0voXFo4fK33EjN5R03rYvJZFqlrLiL
         e9UQ==
X-Forwarded-Encrypted: i=1; AL+hErFthvaFyc2vBIeqjM9iLbS3x6q8fIXBdSY6YxID7yweGSBn1yA/ADsymn8KxKN64sMvX/0imwex9UQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeTB173dPMFu58E6KQ7wVl32J/w752Zh2G6U71UguhAvJZ5FTW
	KcxvbOQiynbwVrdg0RenKIj91Qu2Sh4XGvn/SQQRrUB9dCijj+3i46pt
X-Gm-Gg: AZFdTZfGV7h39OxmPSrp/zRG8/RmtATf/R4SLKFdKjbpC+ljzuXgZl1JvSFu5W3HF7f
	lonR68zLVxcQv6a3VGE7+ILccmCVVNEvipB0sJwuyUUEofqMT/1fs8tJy/S3mN7GMVxucJVb7a+
	a/YQxiDIauCi0V+fLlqrtA2FzUqdOikG6T1jE35eldG5pKuRdzmhcrB3b6YtqBjJLRi5km3YVR+
	CW1im4ZBQLG7XQutdD5mseu2ip4osLeeiOHQjM3NjWo3Rf1a16naQKbr0cPT0bRL6XHqKthANlI
	4UUTXtfnR/S80uCo//GsXfvtTIkAxjw0sjgNQMFm4PQAQmzJJlH25SrTFj1+lWtGaNdiVJ7AbBo
	MXJ+kNbeXC2xBhRGgTQosXWGLKt3gNOfBZKu9nSzUU1q4gqOdWfynFYANGDOZT3fn5iDb06TE+M
	Hf1nJlM8cmaQmqFIQPH3CGLWuyjHXYVe/CaGE2dceEhjWHRK6If/SbGi5hOY1lqvO8e4JhR5Rah
	EXGX5rNS+TcT6Zc/q+mw97TEVNkxGURMMEY5xC/2g9doBOsnqZrloc9tVIlQ2y/CRX99vDc2A8W
	/Xqqf3+sY4M=
X-Received: by 2002:a17:90b:28c8:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3b86f6ec85dmr4759938a91.26.1796879870170;
        Wed, 09 Dec 2026 21:17:50 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f7155sm1090536a91.0.2026.12.09.21.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:17:49 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Pooja Katiyar <pooja.katiyar@intel.com>,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	Jameson Thies <jthies@google.com>,
	Shunbo Shi <shishunbo@cmss.chinamobile.com>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Thu, 10 Dec 2026 13:17:40 +0800
Message-ID: <20261210051740.598462-1-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
ordering in port unregistration"), ucsi_unregister_port() holds
con->lock while it unregisters the partner and its alternate modes.
Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
which does cancel_work_sync(&dp->work).

If dp->work is running at that point, it is waiting in
ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
up when the connector reports disconnected. With a monitor still
attached the connector stays connected, so the work spins on
mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:

  INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
  Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
   cancel_work_sync
   dp_altmode_remove
   device_release_driver
   device_del
   typec_unregister_altmode
   ucsi_unregister_altmodes
   ucsi_unregister_partner
   ucsi_unregister_port
   ucsi_init
   ucsi_init_work

The altmode work itself does not show up in the hung task report
because the trylock/msleep loop keeps scheduling.

This is hit when ucsi_init() fails after the ports were registered (for
example on a PPM command timeout) with a DP sink connected. The stuck
worker also holds the device lock, so a later poweroff hangs in
device_shutdown().

Mark the connector as being unregistered before tearing down the
partner and make ucsi_con_mutex_lock() treat that like a disconnect,
so the altmode work bails out and cancel_work_sync() can complete.

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Cc: stable@vger.kernel.org
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 7 +++++--
 drivers/usb/typec/ucsi/ucsi.h | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index cf5d3d2fd17a..ccea4e8bfe47 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2030,6 +2030,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		WRITE_ONCE(con->unregistering, true);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
@@ -2348,7 +2349,8 @@ EXPORT_SYMBOL_GPL(ucsi_set_drvdata);
  * ucsi_con_mutex_lock - Acquire the connector mutex
  * @con: The connector interface to lock
  *
- * Returns true on success, false if the connector is disconnected
+ * Returns true on success, false if the connector is disconnected or
+ * being unregistered
  */
 bool ucsi_con_mutex_lock(struct ucsi_connector *con)
 {
@@ -2357,7 +2359,8 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
 
 	while (connected && !mutex_locked) {
 		mutex_locked = mutex_trylock(&con->lock) != 0;
-		connected = UCSI_CONSTAT(con, CONNECTED);
+		connected = UCSI_CONSTAT(con, CONNECTED) &&
+			    !READ_ONCE(con->unregistering);
 		if (connected && !mutex_locked)
 			msleep(20);
 	}
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index c695b7e7420d..134ca769f7a1 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -537,6 +537,7 @@ struct ucsi_connector {
 	struct completion complete;
 	struct workqueue_struct *wq;
 	struct list_head partner_tasks;
+	bool unregistering;
 
 	struct typec_port *port;
 	struct typec_partner *partner;
-- 
2.53.0

