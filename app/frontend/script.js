async function checkHealth() {
    const status = document.getElementById('status');

    try {
        const response = await fetch('/api/health');
        const data = await response.json();

        if (data.status === 'healthy') {
            status.textContent = 'Online - Database Connected';
            status.className = 'online';
        } else {
            throw new Error('Database disconnected');
        }
    } catch (error) {
        status.textContent = 'Offline - Connection Error';
        status.className = 'offline';
    }
}

async function loadCards(endpoint, containerId, titleKey) {
    const container = document.getElementById(containerId);

    try {
        const response = await fetch(endpoint);

        if (!response.ok) {
            throw new Error('Request failed');
        }

        const data = await response.json();
        container.replaceChildren();

        data.forEach(item => {
            const card = document.createElement('div');
            card.className = 'card';

            const title = document.createElement('h3');
            title.textContent = item[titleKey];
            card.appendChild(title);

            if (item.description) {
                const paragraph = document.createElement('p');
                paragraph.textContent = item.description;
                card.appendChild(paragraph);
            }

            container.appendChild(card);
        });
    } catch (error) {
        container.textContent = 'Failed to load data';
    }
}

checkHealth();
loadCards('/api/topics', 'topics', 'topic_name');
loadCards('/api/quizzes', 'quizzes', 'title');
