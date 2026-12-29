BEGIN TRANSACTION;

-- Add banwords parameter
INSERT OR IGNORE INTO parameters (key, value)
VALUES ('banwords', '');

INSERT OR IGNORE INTO parameters (key, value)
VALUES ('message_template', '🆕 Title : {title}
💶 Price : {price}
🛍️ Brand : {brand}
<a href="{image}">&#8205;</a>'),
       ('user_agents', '["Vinted-Notifications"]'),
       ('default_headers',
        '{"Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8", "Accept-Language": "en-US,en;q=0.9"}');


UPDATE parameters
SET value = '1.0.5'
WHERE key = 'version';

COMMIT;
